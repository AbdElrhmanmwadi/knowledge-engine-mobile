import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/brand_colors.dart';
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
              icon: AppIcons.attach,
              onPressed: notifier.selectFile,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.supportedFiles, style: context.text.bodySmall),
          ] else ...[
            _CurrentFile(
              state: state,
              onChange: done || state.isBusy ? null : notifier.selectFile,
            ),
            const SizedBox(height: AppSpacing.lg),
            if (done) ...[
              AppBanner(tone: BannerTone.success, message: l10n.documentReady),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.addAnotherDocument,
                icon: AppIcons.add,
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
                onPressed: state.hasSettingsError ? null : notifier.addDocument,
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

/// The chosen file and how far it has come, one bar for each step.
class _CurrentFile extends StatelessWidget {
  const _CurrentFile({required this.state, required this.onChange});

  final FilesState state;
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sections = state.processResponse?.insertedChunks;
    final done = [
      state.fileId != null && !state.isUploading,
      state.processResponse != null && !state.isProcessing,
      state.indexResponse != null && !state.isIndexing,
    ];
    final labels = [l10n.stepUpload, l10n.stepPrepare, l10n.stepIndex];
    final finished = done.where((step) => step).length;
    final current = done.indexOf(false);

    final status = current < 0
        ? l10n.done
        : !state.isBusy && finished == 0
        ? l10n.notAddedYet
        : [
            l10n.stepOf(current + 1, labels.length),
            labels[current],
            if (state.isUploading)
              l10n.percent((state.uploadProgress * 100).round()),
          ].join(' · ');

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.brand.bubble,
        borderRadius: AppRadius.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  state.selectedFileName ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleLarge?.copyWith(
                    color: BrandColors.onField,
                  ),
                ),
              ),
              if (onChange != null)
                TextButton(
                  onPressed: onChange,
                  style: TextButton.styleFrom(
                    foregroundColor: BrandColors.accent,
                  ),
                  child: Text(l10n.change),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              for (final (index, step) in done.indexed) ...[
                if (index > 0) const SizedBox(width: 6),
                Expanded(
                  child: ExcludeSemantics(
                    child: LinearProgressIndicator(
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                      color: BrandColors.accent,
                      backgroundColor: BrandColors.onField.withValues(
                        alpha: 0.25,
                      ),
                      value: step
                          ? 1
                          : !state.isBusy || index != current
                          ? 0
                          : state.isUploading && state.uploadProgress > 0
                          ? state.uploadProgress
                          : null,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Semantics(
            liveRegion: state.isBusy,
            child: Text(
              [
                status,
                if (sections != null && !state.isProcessing)
                  l10n.sectionCount(sections),
              ].join(' · '),
              style: context.text.bodyMedium?.copyWith(
                color: BrandColors.onFieldMuted,
              ),
            ),
          ),
        ],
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
