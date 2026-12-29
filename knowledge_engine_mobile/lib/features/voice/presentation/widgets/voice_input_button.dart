import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../../../../core/network/user_friendly_error.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../data/repositories/voice_repository.dart';

/// Records a short question and hands back its text. Sits inside a text field.
class VoiceInputButton extends StatefulWidget {
  const VoiceInputButton({
    super.key,
    required this.onTranscribed,
    this.onError,
    this.enabled = true,
  });

  final ValueChanged<String> onTranscribed;

  /// Receives a message that is ready to show.
  final ValueChanged<String>? onError;
  final bool enabled;

  @override
  State<VoiceInputButton> createState() => _VoiceInputButtonState();
}

class _VoiceInputButtonState extends State<VoiceInputButton> {
  final AudioRecorder _recorder = AudioRecorder();
  final VoiceRepository _repository = VoiceRepository();

  bool _isRecording = false;
  bool _isTranscribing = false;
  String? _recordingPath;

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (!widget.enabled && !_isRecording) {
      return;
    }
    if (_isRecording) {
      await _stopAndTranscribe();
    } else {
      await _startRecording();
    }
  }

  Future<void> _startRecording() async {
    try {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        _emitError('Microphone access is off. Enable it in system settings.');
        return;
      }
      if (!await _recorder.hasPermission()) {
        _emitError('Recording is not available on this device.');
        return;
      }

      final dir = await getTemporaryDirectory();
      final filePath = p.join(
        dir.path,
        'voice_input_${DateTime.now().millisecondsSinceEpoch}.m4a',
      );
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: filePath,
      );
      if (!mounted) return;
      setState(() {
        _isRecording = true;
        _recordingPath = filePath;
      });
    } catch (error) {
      _emitError(
        UserFriendlyError.message(
          error,
          fallback: 'Could not start recording.',
        ),
      );
    }
  }

  Future<void> _stopAndTranscribe() async {
    String? path;
    try {
      path = await _recorder.stop();
    } catch (error) {
      _emitError(
        UserFriendlyError.message(error, fallback: 'Could not stop recording.'),
      );
    }

    if (!mounted) return;
    setState(() {
      _isRecording = false;
      _isTranscribing = true;
    });

    try {
      final audioPath = path ?? _recordingPath;
      if (audioPath == null || audioPath.isEmpty) {
        _emitError('No recording was captured.');
        return;
      }

      final file = File(audioPath);
      if (!await file.exists()) {
        _emitError('Audio file is missing. Record again.');
        return;
      }

      final response = await _repository.transcribe(audioFile: file);
      final text = response.text.trim();
      if (text.isEmpty) {
        _emitError('No speech was detected.');
        return;
      }
      widget.onTranscribed(text);
    } catch (error) {
      _emitError(
        UserFriendlyError.message(
          error,
          fallback: 'Speech-to-text failed. Please try again.',
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isTranscribing = false;
          _recordingPath = null;
        });
      }
    }
  }

  void _emitError(String message) {
    if (!mounted) return;
    widget.onError?.call(localizeMessage(context.l10n, message));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (_isTranscribing) {
      return SizedBox.square(
        dimension: 48,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: CircularProgressIndicator(
            strokeWidth: 2,
            semanticsLabel: context.l10n.transcribing,
          ),
        ),
      );
    }
    return IconButton(
      tooltip: _isRecording ? context.l10n.stop : context.l10n.askByVoice,
      onPressed: widget.enabled || _isRecording ? _toggleRecording : null,
      style: _isRecording
          ? IconButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            )
          : null,
      icon: Icon(_isRecording ? AppIcons.stop : AppIcons.voice),
    );
  }
}
