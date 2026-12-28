import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/files_notifier.dart';
import '../providers/files_provider.dart';

/// What happened on this page since it was opened. Hidden until there is
/// something in it, and collapsed because it only matters for troubleshooting.
class ActivityLog extends ConsumerWidget {
  const ActivityLog({super.key, required this.projectId});

  final int projectId;

  static String _time(StatusLogEntry entry) =>
      DateFormat('HH:mm:ss', 'en').format(entry.timestamp);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final log =
        ref.watch(filesStateProvider(projectId).select((s) => s.statusLog));
    if (log.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: MoreOptions(
          title: l10n.activityLog,
          icon: Icons.history_rounded,
          children: [
            for (final entry in log.reversed)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    switch (entry.kind) {
                      StatusLogKind.info => Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: context.colors.onSurfaceVariant,
                        ),
                      StatusLogKind.success => Icon(
                          Icons.check_circle_outline_rounded,
                          size: 18,
                          color: context.status.success,
                        ),
                      StatusLogKind.error => Icon(
                          Icons.error_outline_rounded,
                          size: 18,
                          color: context.colors.error,
                        ),
                    },
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        localizeMessage(l10n, entry.message),
                        style: context.text.bodyMedium,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(_time(entry), style: context.text.bodySmall),
                  ],
                ),
              ),
            Wrap(
              children: [
                AppButton(
                  label: l10n.copy,
                  icon: Icons.copy_rounded,
                  kind: AppButtonKind.text,
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(
                        text: [
                          for (final entry in log)
                            '[${_time(entry)}] '
                                '${localizeMessage(l10n, entry.message)}',
                        ].join('\n'),
                      ),
                    );
                    if (context.mounted) showToast(context, l10n.copied);
                  },
                ),
                AppButton(
                  label: l10n.clear,
                  icon: Icons.clear_all_rounded,
                  kind: AppButtonKind.text,
                  onPressed: ref
                      .read(filesNotifierProvider(projectId).notifier)
                      .clearStatus,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
