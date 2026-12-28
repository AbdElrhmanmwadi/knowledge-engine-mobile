import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/config/constants.dart';
import '../../../../core/models/index_push_response.dart';
import '../../../../core/models/process_response.dart';
import '../../../../core/models/upload_response.dart';
import '../../../../core/network/user_friendly_error.dart';
import '../../../projects/presentation/providers/recent_projects_provider.dart';
import '../../data/repositories/file_repository.dart';

enum StatusLogKind { info, success, error }

class StatusLogEntry {
  const StatusLogEntry({
    required this.timestamp,
    required this.message,
    required this.kind,
  });

  final DateTime timestamp;
  final String message;
  final StatusLogKind kind;
}

class FilesState {
  const FilesState({
    required this.currentProjectId,
    this.selectedFile,
    this.selectedFileName,
    this.fileId,
    this.uploadProgress = 0,
    this.isUploading = false,
    this.chunkSize = AppConfig.defaultChunkSize,
    this.overlapSize = AppConfig.defaultOverlapSize,
    this.processDoReset = false,
    this.indexDoReset = false,
    this.isProcessing = false,
    this.processResponse,
    this.isIndexing = false,
    this.indexResponse,
    this.statusLog = const <StatusLogEntry>[],
    this.errorMessage,
    this.chunkSizeError,
    this.overlapSizeError,
  });

  factory FilesState.initial(int projectId) {
    return FilesState(currentProjectId: projectId);
  }

  final int currentProjectId;
  final File? selectedFile;
  final String? selectedFileName;
  final String? fileId;
  final double uploadProgress;
  final bool isUploading;
  final int chunkSize;
  final int overlapSize;
  final bool processDoReset;
  final bool indexDoReset;
  final bool isProcessing;
  final ProcessResponse? processResponse;
  final bool isIndexing;
  final IndexPushResponse? indexResponse;
  final List<StatusLogEntry> statusLog;
  final String? errorMessage;
  final String? chunkSizeError;
  final String? overlapSizeError;

  bool get hasSettingsError =>
      chunkSizeError != null || overlapSizeError != null;

  bool get isBusy => isUploading || isProcessing || isIndexing;
  bool get canUpload => selectedFile != null && !isBusy;
  bool get canProcess => fileId != null && !isBusy;
  bool get canIndex => processResponse != null && !isBusy;

  static const Object _unset = Object();

  FilesState copyWith({
    Object? selectedFile = _unset,
    Object? selectedFileName = _unset,
    Object? fileId = _unset,
    double? uploadProgress,
    bool? isUploading,
    int? chunkSize,
    int? overlapSize,
    bool? processDoReset,
    bool? indexDoReset,
    bool? isProcessing,
    Object? processResponse = _unset,
    bool? isIndexing,
    Object? indexResponse = _unset,
    List<StatusLogEntry>? statusLog,
    Object? errorMessage = _unset,
    Object? chunkSizeError = _unset,
    Object? overlapSizeError = _unset,
  }) {
    return FilesState(
      currentProjectId: currentProjectId,
      selectedFile: identical(selectedFile, _unset)
          ? this.selectedFile
          : selectedFile as File?,
      selectedFileName: identical(selectedFileName, _unset)
          ? this.selectedFileName
          : selectedFileName as String?,
      fileId: identical(fileId, _unset) ? this.fileId : fileId as String?,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      isUploading: isUploading ?? this.isUploading,
      chunkSize: chunkSize ?? this.chunkSize,
      overlapSize: overlapSize ?? this.overlapSize,
      processDoReset: processDoReset ?? this.processDoReset,
      indexDoReset: indexDoReset ?? this.indexDoReset,
      isProcessing: isProcessing ?? this.isProcessing,
      processResponse: identical(processResponse, _unset)
          ? this.processResponse
          : processResponse as ProcessResponse?,
      isIndexing: isIndexing ?? this.isIndexing,
      indexResponse: identical(indexResponse, _unset)
          ? this.indexResponse
          : indexResponse as IndexPushResponse?,
      statusLog: statusLog ?? this.statusLog,
      errorMessage: identical(errorMessage, _unset)
          ? this.errorMessage
          : errorMessage as String?,
      chunkSizeError: identical(chunkSizeError, _unset)
          ? this.chunkSizeError
          : chunkSizeError as String?,
      overlapSizeError: identical(overlapSizeError, _unset)
          ? this.overlapSizeError
          : overlapSizeError as String?,
    );
  }
}

class FilesNotifier extends AsyncNotifier<FilesState> {
  FilesNotifier(this._projectId);

  static const _overlapTooLarge =
      'Segment overlap must be smaller than the segment size.';

  final int _projectId;
  late FileRepository _repository;
  SharedPreferences? _prefs;

  @override
  FilesState build() {
    _repository = FileRepository();
    _warmSharedPreferences();
    return FilesState.initial(_projectId);
  }

  FilesState get _currentState =>
      state.maybeWhen(data: (value) => value, orElse: () => FilesState.initial(_projectId));

  void _updateState(FilesState nextState) {
    state = AsyncValue.data(nextState);
  }

  Future<void> selectFile() async {
    clearError();

    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: SupportedFileTypes.extensions
            .map((extension) => extension.replaceFirst('.', ''))
            .toList(),
      );

      if (result == null || result.files.isEmpty) {
        return;
      }

      final pickedFile = result.files.single;
      final path = pickedFile.path;
      if (path == null || path.isEmpty) {
        _setError('This file cannot be read on this device. Choose another one.');
        return;
      }

      if (!SupportedFileTypes.isSupported(pickedFile.name)) {
        _setError(
          'This file type is not supported.',
        );
        return;
      }

      _repository.clearCurrentFile();
      _updateState(_currentState.copyWith(
        selectedFile: File(path),
        selectedFileName: pickedFile.name,
        fileId: null,
        uploadProgress: 0,
        processResponse: null,
        indexResponse: null,
        errorMessage: null,
      ));
      _addToLog('Selected ${pickedFile.name}', StatusLogKind.info);
    } catch (error) {
      _setError('The file list could not be opened.');
    }
  }

  /// Takes the selected file all the way to being searchable. It stops at the
  /// first step that fails, and calling it again continues from that step.
  Future<void> addDocument() async {
    clearError();
    if (!_validateParameters()) return;
    if (_currentState.fileId == null) await uploadFile();
    if (!ref.mounted || _currentState.fileId == null) return;
    if (_currentState.processResponse == null) await processFile();
    if (!ref.mounted || _currentState.processResponse == null) return;
    if (_currentState.indexResponse == null) await pushIndex();
  }

  Future<void> uploadFile() async {
    final currentState = _currentState;
    final selectedFile = currentState.selectedFile;
    final selectedFileName = currentState.selectedFileName;

    if (selectedFile == null || selectedFileName == null) {
      _setError('Choose a file before uploading.');
      return;
    }

    _updateState(currentState.copyWith(
      isUploading: true,
      uploadProgress: 0,
      fileId: null,
      processResponse: null,
      indexResponse: null,
      errorMessage: null,
    ));
    _addToLog('Uploading $selectedFileName', StatusLogKind.info);

    try {
      final response = await _repository.uploadFile(
        projectId: currentState.currentProjectId,
        file: selectedFile,
        onProgress: (sent, total) {
          if (total <= 0) {
            return;
          }

          final progress = (sent / total).clamp(0.0, 1.0).toDouble();
          _updateState(_currentState.copyWith(uploadProgress: progress));
        },
      );

      _handleUploadSuccess(response, selectedFileName);
    } catch (error) {
      _updateState(_currentState.copyWith(
        isUploading: false,
        uploadProgress: 0,
      ));
      _setError(UserFriendlyError.message(
        error,
        fallback: 'Upload failed. Please try again.',
      ));
    }
  }

  Future<void> processFile() async {
    clearError();
    final currentState = _currentState;
    final fileId = currentState.fileId;

    if (fileId == null || fileId.isEmpty) {
      _setError('Upload a file first.');
      return;
    }

    if (!_validateParameters()) return;

    _updateState(_currentState.copyWith(
      isProcessing: true,
      indexResponse: null,
      errorMessage: null,
    ));
    _addToLog('Preparing the document', StatusLogKind.info);

    try {
      final response = await _repository.processFile(
        projectId: currentState.currentProjectId,
        fileId: fileId,
        chunkSize: currentState.chunkSize,
        overlapSize: currentState.overlapSize,
        doReset: currentState.processDoReset,
      );

      _updateState(_currentState.copyWith(
        isProcessing: false,
        processResponse: response,
        errorMessage: null,
      ));
      _addToLog(
        'Document prepared: ${response.insertedChunks} sections',
        StatusLogKind.success,
      );
    } catch (error) {
      _updateState(_currentState.copyWith(
        isProcessing: false,
      ));
      _setError(UserFriendlyError.message(
        error,
        fallback: 'The document could not be prepared. Please try again.',
      ));
    }
  }

  Future<void> pushIndex() async {
    clearError();
    final currentState = _currentState;

    if (currentState.processResponse == null) {
      _setError('Prepare the document first.');
      return;
    }

    _updateState(currentState.copyWith(
      isIndexing: true,
      errorMessage: null,
    ));
    _addToLog('Updating the knowledge base', StatusLogKind.info);

    try {
      final response = await _repository.pushIndex(
        projectId: currentState.currentProjectId,
        doReset: currentState.indexDoReset,
      );

      _updateState(_currentState.copyWith(
        isIndexing: false,
        indexResponse: response,
        errorMessage: null,
      ));

      _addToLog('The document is ready', StatusLogKind.success);
    } catch (error) {
      _updateState(_currentState.copyWith(
        isIndexing: false,
      ));
      _setError(UserFriendlyError.message(
        error,
        fallback: 'Couldn’t update the knowledge base. Please try again.',
      ));
    }
  }

  void updateChunkSize(String value) {
    clearError();
    final parsed = int.tryParse(value.trim());

    if (parsed == null) {
      _updateState(_currentState.copyWith(
        chunkSizeError: 'Segment size must be a number.',
      ));
      return;
    }

    if (parsed < ValidationConstants.minChunkSize ||
        parsed > ValidationConstants.maxChunkSize) {
      _updateState(_currentState.copyWith(
        chunkSizeError:
            'Segment size must be between ${ValidationConstants.minChunkSize} and ${ValidationConstants.maxChunkSize}.',
      ));
      return;
    }

    _updateState(_currentState.copyWith(
      chunkSize: parsed,
      chunkSizeError: null,
      // Judged again together with the new size on the next attempt.
      overlapSizeError: _currentState.overlapSizeError == _overlapTooLarge
          ? null
          : _currentState.overlapSizeError,
    ));
  }

  void updateOverlapSize(String value) {
    clearError();
    final parsed = int.tryParse(value.trim());

    if (parsed == null) {
      _updateState(_currentState.copyWith(
        overlapSizeError: 'Segment overlap must be a number.',
      ));
      return;
    }

    if (parsed < ValidationConstants.minOverlapSize ||
        parsed > ValidationConstants.maxOverlapSize) {
      _updateState(_currentState.copyWith(
        overlapSizeError:
            'Segment overlap must be between ${ValidationConstants.minOverlapSize} and ${ValidationConstants.maxOverlapSize}.',
      ));
      return;
    }

    _updateState(_currentState.copyWith(
      overlapSize: parsed,
      overlapSizeError: null,
    ));
  }

  void toggleProcessDoReset(bool value) {
    _updateState(_currentState.copyWith(processDoReset: value));
  }

  void toggleIndexDoReset(bool value) {
    _updateState(_currentState.copyWith(indexDoReset: value));
  }

  void clearStatus() {
    _updateState(_currentState.copyWith(statusLog: const <StatusLogEntry>[]));
  }

  void clearError() {
    _updateState(_currentState.copyWith(errorMessage: null));
  }

  void _handleUploadSuccess(UploadResponse response, String fileName) {
    _updateState(_currentState.copyWith(
      isUploading: false,
      uploadProgress: 1,
      fileId: response.fileId,
      errorMessage: null,
    ));
    _persistLatestFileId(response.fileId);
    _addToLog('Uploaded $fileName', StatusLogKind.success);
    ref.invalidate(projectFilesProvider(_projectId));
  }

  Future<void> _warmSharedPreferences() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> _persistLatestFileId(String fileId) async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setString(
      StorageKeys.latestFileIdForProject(_projectId),
      fileId,
    );
  }

  bool _validateParameters() {
    final currentState = _currentState;
    final chunkValid =
        currentState.chunkSize >= ValidationConstants.minChunkSize &&
            currentState.chunkSize <= ValidationConstants.maxChunkSize;
    final overlapValid =
        currentState.overlapSize >= ValidationConstants.minOverlapSize &&
            currentState.overlapSize <= ValidationConstants.maxOverlapSize;
    final overlapFits = currentState.overlapSize < currentState.chunkSize;

    _updateState(currentState.copyWith(
      chunkSizeError: chunkValid
          ? null
          : 'Segment size must be between ${ValidationConstants.minChunkSize} and ${ValidationConstants.maxChunkSize}.',
      overlapSizeError: overlapValid
          ? (overlapFits
              ? null
              : _overlapTooLarge)
          : 'Segment overlap must be between ${ValidationConstants.minOverlapSize} and ${ValidationConstants.maxOverlapSize}.',
    ));

    if (!chunkValid || !overlapValid || !overlapFits) {
      _setError('Correct the segment settings and try again.');
    }

    return chunkValid && overlapValid && overlapFits;
  }

  void _setError(String message) {
    _updateState(_currentState.copyWith(errorMessage: message));
    _addToLog(message, StatusLogKind.error);
  }

  void _addToLog(String message, StatusLogKind kind) {
    final nextLog = List<StatusLogEntry>.from(_currentState.statusLog)
      ..add(
        StatusLogEntry(
          timestamp: DateTime.now(),
          message: message,
          kind: kind,
        ),
      );

    if (nextLog.length > 50) {
      nextLog.removeRange(0, nextLog.length - 50);
    }

    _updateState(_currentState.copyWith(statusLog: nextLog));
  }
}
