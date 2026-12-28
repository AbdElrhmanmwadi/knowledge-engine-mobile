import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/files_notifier.dart';
import '../providers/files_provider.dart';

/// Picks a file and takes it through upload, preparation and indexing with one
/// button. Each step can still be run on its own under the advanced options.
class AddDocumentCard extends ConsumerWidget {
  const AddDocumentCard({super.key, required this.projectId});

  final int projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(filesStateProvider(projectId));
    final notifier = ref.read(filesNotifierProvider(projectId).notifier);
    final fileName = state.selectedFileName;
    final done = state.indexResponse != null;

    return SectionCard(
      title: l10n.addDocument,
      subtitle: l10n.addDocumentHint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (fileName == null) ...[
            AppButton(
              label: l10n.chooseFile,
              icon: Icons.attach_file_rounded,
              onPressed: notifier.selectFile,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.supportedFiles, style: context.text.bodySmall),
          ] else ...[
            Row(
              children: [
                Icon(
                  Icons.description_outlined,
                  color: context.colors.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    fileName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleSmall,
                  ),
                ),
                if (!done)
                  TextButton(
                    onPressed: state.isBusy ? null : notifier.selectFile,
                    child: Text(l10n.change),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            _Steps(state: state),
            const SizedBox(height: AppSpacing.lg),
            if (done) ...[
              AppBanner(
                tone: BannerTone.success,
                message: l10n.documentReady,
              ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.addAnotherDocument,
                icon: Icons.add_rounded,
                onPressed: state.isBusy ? null : notifier.selectFile,
              ),
            ] else ...[
              AppButton(
                label: state.isBusy
                    ? l10n.adding
                    : state.fileId == null
                        ? l10n.addToProject
                        : l10n.continueAdding,
                loading: state.isBusy,
                onPressed:
                    state.hasSettingsError ? null : notifier.addDocument,
              ),
              if (state.fileId == null)
                AppButton(
                  label: l10n.uploadOnly,
                  kind: AppButtonKind.text,
                  onPressed: state.isBusy ? null : notifier.uploadFile,
                ),
            ],
            _Advanced(state: state, notifier: notifier),
          ],
        ],
      ),
    );
  }
}

enum _StepStatus { waiting, running, done }

class _Steps extends StatelessWidget {
  const _Steps({required this.state});

  final FilesState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    _StepStatus status({required bool running, required bool done}) => running
        ? _StepStatus.running
        : done
            ? _StepStatus.done
            : _StepStatus.waiting;
    final sections = state.processResponse?.insertedChunks;

    return Column(
      children: [
        _Step(
          label: l10n.stepUpload,
          status: status(running: state.isUploading, done: state.fileId != null),
          progress: state.uploadProgress,
          note: state.isUploading
              ? l10n.percent((state.uploadProgress * 100).round())
              : null,
        ),
        _Step(
          label: l10n.stepPrepare,
          status: status(
            running: state.isProcessing,
            done: state.processResponse != null,
          ),
          note: sections == null || state.isProcessing
              ? null
              : l10n.sectionCount(sections),
        ),
        _Step(
          label: l10n.stepIndex,
          status: status(
            running: state.isIndexing,
            done: state.indexResponse != null,
          ),
        ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.label,
    required this.status,
    this.note,
    this.progress,
  });

  final String label;
  final _StepStatus status;
  final String? note;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final waiting = status == _StepStatus.waiting;
    final statusText = note ??
        switch (status) {
          _StepStatus.waiting => l10n.stepWaiting,
          _StepStatus.running => l10n.stepRunning,
          _StepStatus.done => l10n.done,
        };
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 24,
              child: switch (status) {
                _StepStatus.waiting => Icon(
                    Icons.radio_button_unchecked_rounded,
                    size: 20,
                    color: context.colors.outline,
                  ),
                _StepStatus.running => Padding(
                    padding: const EdgeInsets.all(3),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      value: progress == 0 ? null : progress,
                    ),
                  ),
                _StepStatus.done => Icon(
                    Icons.check_circle_rounded,
                    size: 20,
                    color: context.status.success,
                  ),
              },
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                label,
                style: context.text.bodyMedium?.copyWith(
                  color: waiting ? context.colors.onSurfaceVariant : null,
                ),
              ),
            ),
            Text(statusText, style: context.text.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _Advanced extends StatelessWidget {
  const _Advanced({required this.state, required this.notifier});

  final FilesState state;
  final FilesNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final busy = state.isBusy;
    String? localized(String? error) =>
        error == null ? null : localizeMessage(l10n, error);

    return MoreOptions(
      title: l10n.advanced,
      subtitle: l10n.defaultsWork,
      children: [
        _NumberField(
          label: l10n.chunkSize,
          initialValue: state.chunkSize,
          helper: l10n.rangeLimit(
            ValidationConstants.minChunkSize,
            ValidationConstants.maxChunkSize,
          ),
          error: localized(state.chunkSizeError),
          enabled: !busy,
          onChanged: notifier.updateChunkSize,
        ),
        const SizedBox(height: AppSpacing.lg),
        _NumberField(
          label: l10n.overlapSize,
          initialValue: state.overlapSize,
          helper: l10n.rangeLimit(
            ValidationConstants.minOverlapSize,
            ValidationConstants.maxOverlapSize,
          ),
          error: localized(state.overlapSizeError),
          enabled: !busy,
          onChanged: notifier.updateOverlapSize,
        ),
        const SizedBox(height: AppSpacing.sm),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.replacePreviousPreparation),
          subtitle: Text(l10n.replacePreviousSubtitle),
          value: state.processDoReset,
          onChanged: busy ? null : notifier.toggleProcessDoReset,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.fullRebuild),
          subtitle: Text(l10n.fullRebuildSubtitle),
          value: state.indexDoReset,
          onChanged: busy ? null : notifier.toggleIndexDoReset,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(l10n.runOneStep, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.prepareDocument,
          kind: AppButtonKind.secondary,
          onPressed: state.canProcess && !state.hasSettingsError
              ? notifier.processFile
              : null,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.updateKnowledgeBase,
          kind: AppButtonKind.secondary,
          onPressed: state.canIndex ? notifier.pushIndex : null,
        ),
      ],
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.label,
    required this.initialValue,
    required this.helper,
    required this.error,
    required this.enabled,
    required this.onChanged,
  });

  final String label;
  final int initialValue;
  final String helper;
  final String? error;
  final bool enabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
        initialValue: '$initialValue',
        enabled: enabled,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          helperText: helper,
          errorText: error,
        ),
      );
}
