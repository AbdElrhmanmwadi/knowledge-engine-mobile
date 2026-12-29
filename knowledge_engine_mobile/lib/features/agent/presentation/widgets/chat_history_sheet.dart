import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/answer_text.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../providers/agent_provider.dart';

/// Lists the stored conversations. Resolves to the one to open, if any.
Future<int?> showChatHistory(BuildContext context, int projectId) =>
    showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ChatHistorySheet(projectId: projectId),
    );

class _ChatHistorySheet extends ConsumerWidget {
  const _ChatHistorySheet({required this.projectId});

  final int projectId;

  Future<void> _delete(BuildContext context, WidgetRef ref, int id) async {
    final l10n = context.l10n;
    final notifier = ref.read(agentNotifierProvider(projectId).notifier);
    final confirmed = await confirmAction(
      context,
      title: l10n.agentDeleteSession,
      message: l10n.agentDeleteSessionBody,
      confirmLabel: l10n.delete,
    );
    if (confirmed) await notifier.deleteSession(id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(agentStateProvider(projectId));
    final notifier = ref.read(agentNotifierProvider(projectId).notifier);
    final sessions = state.sessions;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      builder: (context, controller) => RefreshIndicator(
        onRefresh: notifier.loadSessions,
        child: ListView(
          controller: controller,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          children: [
            Semantics(
              header: true,
              child: Text(l10n.agentHistory, style: context.text.titleLarge),
            ),
            const SizedBox(height: AppSpacing.md),
            if (state.sessionsError case final error?)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: AppBanner.error(
                  localizeMessage(l10n, error),
                  actionLabel: l10n.retry,
                  onAction: notifier.loadSessions,
                ),
              ),
            if (sessions.isEmpty && state.isLoadingSessions)
              for (var i = 0; i < 4; i++)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: SkeletonBox(height: 20),
                )
            else if (sessions.isEmpty && state.sessionsError == null)
              Center(
                child: EmptyState(
                  icon: AppIcons.chatFilled,
                  title: l10n.agentNoSessions,
                ),
              ),
            for (final session in sessions)
              ListTile(
                contentPadding: EdgeInsets.zero,
                selected: session.sessionId == state.sessionId,
                leading: const Icon(AppIcons.chat),
                title: Text(
                  session.title.trim().isEmpty
                      ? l10n.agentUntitledSession
                      : session.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textDirection: contentDirection(session.title),
                  // Read in its own direction, aligned like the other rows.
                  textAlign: Directionality.of(context) == TextDirection.rtl
                      ? TextAlign.right
                      : TextAlign.left,
                  style: context.text.bodyLarge,
                ),
                trailing: IconButton(
                  tooltip: l10n.agentDeleteSession,
                  icon: const Icon(AppIcons.delete),
                  onPressed: () => _delete(context, ref, session.sessionId),
                ),
                onTap: () => Navigator.of(context).pop(session.sessionId),
              ),
          ],
        ),
      ),
    );
  }
}
