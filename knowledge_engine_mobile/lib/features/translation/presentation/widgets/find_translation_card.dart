import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/translation_provider.dart';

/// Looks up an earlier translation by its number.
class FindTranslationCard extends ConsumerWidget {
  const FindTranslationCard({super.key, required this.projectId});

  final int projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(translationStateProvider(projectId));
    final notifier = ref.read(translationNotifierProvider(projectId).notifier);
    final canFind = state.jobStatusIdInput.trim().isNotEmpty && state.canCheck;
    // Once a translation is on screen, its own card shows what went wrong.
    final error = state.hasVisibleStatusCard ? null : state.statusError;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: MoreOptions(
          title: l10n.findTranslation,
          icon: AppIcons.search,
          children: [
            TextField(
              enabled: !state.isBusy,
              keyboardType: TextInputType.number,
              onChanged: notifier.updateJobStatusId,
              onSubmitted: (_) {
                if (canFind) notifier.checkJobStatus();
              },
              decoration: InputDecoration(
                labelText: l10n.translationNumberLabel,
                errorText: state.jobStatusIdError == null
                    ? null
                    : localizeMessage(l10n, state.jobStatusIdError!),
              ),
            ),
            if (error != null) ...[
              const SizedBox(height: AppSpacing.md),
              AppBanner.error(localizeMessage(l10n, error)),
            ],
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: state.isCheckingStatus ? l10n.checking : l10n.showStatus,
              loading: state.isCheckingStatus,
              kind: AppButtonKind.secondary,
              onPressed: canFind ? notifier.checkJobStatus : null,
            ),
          ],
        ),
      ),
    );
  }
}
