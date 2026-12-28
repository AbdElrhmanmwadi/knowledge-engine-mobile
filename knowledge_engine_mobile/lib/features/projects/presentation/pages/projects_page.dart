import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/app_settings_sheet.dart';
import '../../../../core/widgets/directional_icon.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../providers/projects_notifier.dart';
import '../providers/recent_projects_provider.dart';

/// A project in the list. [createdAt] is unknown for a project that was only
/// opened by number on this device.
typedef _Entry = ({int id, DateTime? createdAt});

/// Home: every project in one list, the ones used last on top.
class ProjectsPage extends ConsumerStatefulWidget {
  const ProjectsPage({super.key});

  @override
  ConsumerState<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends ConsumerState<ProjectsPage> {
  int? _deleting;

  void _open(int id) {
    unawaited(ref.read(projectsNotifierProvider.notifier).rememberProject(id));
    unawaited(context.push('/dashboard', extra: id));
  }

  Future<void> _create() async {
    final id = await ref.read(projectsNotifierProvider.notifier).createProject();
    if (id != null && mounted) unawaited(context.push('/dashboard', extra: id));
  }

  Future<void> _openByNumber() async {
    final id = await showDialog<int>(
      context: context,
      builder: (_) => const _OpenByNumberDialog(),
    );
    if (id != null && mounted) unawaited(context.push('/dashboard', extra: id));
  }

  Future<void> _delete(int id) async {
    final l10n = context.l10n;
    // This erases the project on the server too.
    final confirmed = await confirmAction(
      context,
      title: l10n.deleteProjectConfirmTitle(id),
      message: l10n.deleteProjectConfirmBody,
      confirmLabel: l10n.delete,
    );
    if (!confirmed || !mounted) return;
    setState(() => _deleting = id);
    final deleted =
        await ref.read(projectsNotifierProvider.notifier).deleteProject(id);
    if (!mounted) return;
    setState(() => _deleting = null);
    showToast(
      context,
      deleted ? l10n.projectDeleted(id) : l10n.couldNotDeleteProject(id),
    );
  }

  Future<void> _signOut() async {
    final l10n = context.l10n;
    final confirmed = await confirmAction(
      context,
      title: l10n.logoutConfirmTitle,
      message: l10n.logoutConfirmBody,
      confirmLabel: l10n.logout,
      danger: false,
    );
    // The router's auth redirect leads back to the sign-in page.
    if (confirmed) await ref.read(authNotifierProvider.notifier).logout();
  }

  Future<void> _refresh() async {
    ref.invalidate(recentProjectsProvider);
    ref.invalidate(projectsListProvider);
    try {
      await ref.read(projectsListProvider.future);
    } catch (_) {
      // The page shows the failure itself.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final form = ref.watch(projectsNotifierProvider).asData?.value;
    final recent = ref.watch(recentProjectsProvider).asData?.value ?? const [];
    final server = ref.watch(projectsListProvider);
    final fromServer = server.asData?.value ?? const [];

    final dates = {for (final p in fromServer) p.projectId: p.createdAt};
    final entries = <_Entry>[
      for (final id in {...recent, ...dates.keys})
        (id: id, createdAt: dates[id]),
    ];
    final loading = server.isLoading && !server.hasValue;
    final creating = form?.isLoading ?? false;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: Text(l10n.yourProjects),
        actions: [
          IconButton(
            tooltip: l10n.openByNumber,
            icon: const Icon(Icons.tag_rounded),
            onPressed: _openByNumber,
          ),
          AppSettingsButton(onSignOut: _signOut),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      floatingActionButton: entries.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: creating ? null : _create,
              icon: creating
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.add_rounded),
              label: Text(creating ? l10n.creating : l10n.newProject),
            ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final side = ((constraints.maxWidth - AppSpacing.pageWidth) / 2)
                .clamp(AppSpacing.lg, double.infinity);
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              // Leaves room so the button never covers the last project.
              padding: EdgeInsets.fromLTRB(side, AppSpacing.lg, side, 96),
              children: [
                if (form?.errorMessage case final message?) ...[
                  AppBanner.error(localizeMessage(l10n, message)),
                  const SizedBox(height: AppSpacing.lg),
                ],
                if (server.hasError && !server.isLoading) ...[
                  AppBanner.error(
                    l10n.couldNotLoadProjects,
                    actionLabel: l10n.retry,
                    onAction: _refresh,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                for (final entry in entries) ...[
                  _ProjectTile(
                    entry: entry,
                    deleting: _deleting == entry.id,
                    onOpen: () => _open(entry.id),
                    onDelete: () => _delete(entry.id),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
                if (loading)
                  for (var i = 0; i < 3; i++) ...[
                    const _ProjectTileSkeleton(),
                    const SizedBox(height: AppSpacing.sm),
                  ]
                else if (entries.isEmpty && !server.hasError)
                  Center(
                    child: EmptyState(
                      icon: Icons.create_new_folder_outlined,
                      title: l10n.noProjectsYet,
                      message: l10n.noProjectsHint,
                      action: AppButton(
                        label: creating ? l10n.creating : l10n.newProject,
                        icon: Icons.add_rounded,
                        loading: creating,
                        onPressed: _create,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({
    required this.entry,
    required this.deleting,
    required this.onOpen,
    required this.onDelete,
  });

  final _Entry entry;
  final bool deleting;
  final VoidCallback onOpen;
  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final created = entry.createdAt;
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Dismissible(
      key: ValueKey('project_${entry.id}'),
      direction:
          deleting ? DismissDirection.none : DismissDirection.endToStart,
      // The tile leaves with the refreshed list, never by the swipe alone.
      confirmDismiss: (_) async {
        unawaited(HapticFeedback.mediumImpact());
        await onDelete();
        return false;
      },
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        decoration: BoxDecoration(
          color: context.colors.errorContainer,
          borderRadius: AppRadius.card,
        ),
        child: Icon(
          Icons.delete_outline_rounded,
          color: context.colors.onErrorContainer,
        ),
      ),
      child: Card(
        child: ListTile(
          enabled: !deleting,
          onTap: onOpen,
          minTileHeight: 72,
          contentPadding: const EdgeInsetsDirectional.only(
            start: AppSpacing.lg,
            end: AppSpacing.xs,
          ),
          leading: const Icon(Icons.folder_outlined),
          title: Text(l10n.projectNumber(entry.id)),
          subtitle: deleting
              ? Text(l10n.deleting)
              : created == null
                  ? null
                  : Text(
                      l10n.createdOn(
                        DateFormat.yMMMd(locale).format(created.toLocal()),
                      ),
                    ),
          trailing: deleting
              ? const Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PopupMenuButton<void>(
                      tooltip: l10n.moreActionsFor(entry.id),
                      icon: const Icon(Icons.more_vert_rounded),
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          onTap: onDelete,
                          child: Row(
                            children: [
                              Icon(
                                Icons.delete_outline_rounded,
                                color: context.colors.error,
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Text(
                                l10n.delete,
                                style: TextStyle(color: context.colors.error),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const DirectionalIcon(Icons.chevron_right_rounded),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ProjectTileSkeleton extends StatelessWidget {
  const _ProjectTileSkeleton();

  @override
  Widget build(BuildContext context) => const Card(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              SkeletonBox(width: 24, height: 24),
              SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBox(width: 140),
                    SizedBox(height: AppSpacing.sm),
                    SkeletonBox(width: 90, height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}

/// Opens a project that is not in the list, by its number.
class _OpenByNumberDialog extends ConsumerStatefulWidget {
  const _OpenByNumberDialog();

  @override
  ConsumerState<_OpenByNumberDialog> createState() =>
      _OpenByNumberDialogState();
}

class _OpenByNumberDialogState extends ConsumerState<_OpenByNumberDialog> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Forget the mistake shown the last time the dialog was open.
    final notifier = ref.read(projectsNotifierProvider.notifier);
    Future.microtask(notifier.clearErrors);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final notifier = ref.read(projectsNotifierProvider.notifier)
      ..updateProjectInput(_controller.text);
    if (!notifier.validateAndOpenProject()) return;
    final id = int.parse(_controller.text.trim());
    notifier.updateProjectInput('');
    Navigator.of(context).pop(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error =
        ref.watch(projectsNotifierProvider).asData?.value.validationError;
    return AlertDialog(
      title: Text(l10n.openByNumber),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: l10n.projectId,
          hintText: l10n.projectIdHint,
          errorText: error == null ? null : localizeMessage(l10n, error),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.openProject)),
      ],
    );
  }
}
