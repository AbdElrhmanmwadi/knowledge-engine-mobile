import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/models/project_file.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/translation_notifier.dart';
import '../providers/translation_provider.dart';
import 'language_names.dart';

/// Progress and result of the translation being followed.
class TranslationStatusCard extends ConsumerWidget {
  const TranslationStatusCard({super.key, required this.projectId});

  final int projectId;

  static const _intervals = [1, 3, 5, 10, 15, 30];

  Future<void> _download(
    BuildContext context,
    TranslationNotifier notifier,
  ) async {
    final path = await notifier.downloadResultFile();
    // A failure is shown inside the card.
    if (path != null && context.mounted) {
      showToast(context, context.l10n.translationSaved);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(translationStateProvider(projectId));
    final notifier = ref.read(translationNotifierProvider(projectId).notifier);
    final created = state.createdJobResponse;
    final job = state.jobStatusResponse?.job;
    final status =
        (job?.status ?? created?.status ?? JobStatus.pending).toLowerCase();
    final completed = status == JobStatus.completed;
    final failed = status == JobStatus.failed;
    final source = job?.sourceLang ?? created?.sourceLang;
    final target = job?.targetLang ?? created?.targetLang;
    final result = job?.resultFileId?.trim() ?? '';
    final reason = job?.errorMessage?.trim() ?? '';
    final refreshed = state.lastRefreshTime;
    final number = job?.jobId ?? created?.jobId;

    return SectionCard(
      title: l10n.translationStatus,
      trailing: switch (status) {
        JobStatus.completed => AppBadge(
            label: l10n.statusCompleted,
            tone: BannerTone.success,
            icon: AppIcons.done,
          ),
        JobStatus.failed => AppBadge(
            label: l10n.statusFailed,
            tone: BannerTone.error,
            icon: AppIcons.error,
          ),
        JobStatus.processing => AppBadge(
            label: l10n.statusProcessing,
            tone: BannerTone.info,
            icon: AppIcons.refresh,
          ),
        _ => AppBadge(
            label: l10n.statusPending,
            tone: BannerTone.warning,
            icon: AppIcons.waiting,
          ),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (source != null && target != null)
            Text(
              languagePair(l10n, source, target),
              style: context.text.bodyLarge,
            ),
          if (result.isNotEmpty)
            Text(
              // Named after the stored original, so it carries two prefixes.
              ProjectFile.displayNameOf(ProjectFile.displayNameOf(result)),
              style: context.text.bodyMedium,
            ),
          if (!completed && !failed) ...[
            const SizedBox(height: AppSpacing.md),
            LinearProgressIndicator(
              value: switch (job?.progressPercentage) {
                final percent? when percent > 0 => percent.clamp(0, 100) / 100,
                _ => null,
              },
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
              semanticsLabel: l10n.translationStatus,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.translationRunning, style: context.text.bodySmall),
          ],
          if (failed) ...[
            const SizedBox(height: AppSpacing.md),
            AppBanner.error(
              reason.isEmpty
                  ? l10n.translationFailed
                  : localizeMessage(l10n, reason),
            ),
          ],
          for (final error in [state.statusError, state.downloadError])
            if (error != null && error.trim().isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              AppBanner.error(localizeMessage(l10n, error)),
            ],
          const SizedBox(height: AppSpacing.lg),
          if (completed)
            AppButton(
              label: state.isDownloading ? l10n.downloading : l10n.download,
              icon: AppIcons.download,
              loading: state.isDownloading,
              onPressed: () => _download(context, notifier),
            )
          else if (!failed)
            AppButton(
              label: state.isCheckingStatus ? l10n.checking : l10n.refresh,
              icon: AppIcons.refresh,
              kind: AppButtonKind.secondary,
              loading: state.isCheckingStatus,
              onPressed: state.canCheck ? notifier.checkJobStatus : null,
            ),
          AppButton(
            label: l10n.hideTranslation,
            kind: AppButtonKind.text,
            onPressed: notifier.clearJob,
          ),
          MoreOptions(
            title: l10n.options,
            children: [
              if (!completed && !failed) ...[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.keepUpdatingAutomatically),
                  value: state.autoRefreshEnabled,
                  onChanged: notifier.toggleAutoRefresh,
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<int>(
                  icon: const Icon(AppIcons.expand),
                  initialValue: state.refreshIntervalSeconds,
                  decoration:
                      InputDecoration(labelText: l10n.refreshIntervalLabel),
                  items: [
                    for (final seconds in _intervals)
                      DropdownMenuItem(
                        value: seconds,
                        child: Text(l10n.secondsWithCount(seconds)),
                      ),
                  ],
                  onChanged: (seconds) {
                    if (seconds != null) {
                      notifier.updateRefreshInterval(seconds);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              if (number != null)
                SelectableText(
                  l10n.translationNumber(number),
                  style: context.text.bodySmall,
                ),
              if (refreshed != null)
                Text(
                  l10n.lastUpdated(
                    DateFormat('HH:mm:ss', 'en').format(refreshed),
                  ),
                  style: context.text.bodySmall,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
