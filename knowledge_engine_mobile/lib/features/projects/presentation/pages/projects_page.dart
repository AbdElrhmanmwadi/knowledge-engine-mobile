import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/brand_colors.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/app_settings_sheet.dart';
import '../../../../core/widgets/directional_icon.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hero_page.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/tone_avatar.dart';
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
    final id = await ref
        .read(projectsNotifierProvider.notifier)
        .createProject();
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
    final deleted = await ref
        .read(projectsNotifierProvider.notifier)
        .deleteProject(id);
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

    return HeroPage(
      onRefresh: _refresh,
      appBar: AppBar(
        title: Text(
          l10n.appTitle,
          style: context.text.titleMedium?.copyWith(color: BrandColors.accent),
        ),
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
      hero: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.homeHeadline,
            style: context.text.displayMedium?.copyWith(
              color: BrandColors.onField,
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            label: creating ? l10n.creating : l10n.newProject,
            icon: Icons.add_rounded,
            kind: AppButtonKind.accent,
            loading: creating,
            onPressed: _create,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l10n.yourProjects, style: context.text.headlineSmall),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (form?.errorMessage case final message?) ...[
            AppBanner.error(localizeMessage(l10n, message)),
            const SizedBox(height: AppSpacing.md),
          ],
          if (server.hasError && !server.isLoading) ...[
            AppBanner.error(
              l10n.couldNotLoadProjects,
              actionLabel: l10n.retry,
              onAction: _refresh,
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          for (final (index, entry) in entries.indexed) ...[
            if (index > 0) const Divider(),
            _ProjectTile(
              entry: entry,
              deleting: _deleting == entry.id,
              onOpen: () => _open(entry.id),
              onDelete: () => _delete(entry.id),
            ),
          ],
          if (loading)
            for (var i = 0; i < 3; i++) const _ProjectTileSkeleton()
          else if (entries.isEmpty && !server.hasError)
            Center(
              child: EmptyState(
                icon: Icons.create_new_folder_outlined,
                title: l10n.noProjectsYet,
                message: l10n.noProjectsHint,
              ),
            ),
        ],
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
      direction: deleting ? DismissDirection.none : DismissDirection.endToStart,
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
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          enabled: !deleting,
          onTap: onOpen,
          minTileHeight: 80,
          contentPadding: EdgeInsets.zero,
          leading: ToneAvatar(icon: Icons.folder_outlined, seed: entry.id),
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
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
    child: Row(
      children: [
        SkeletonBox(width: 48, height: 48, borderRadius: 24),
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
    final error = ref
        .watch(projectsNotifierProvider)
        .asData
        ?.value
        .validationError;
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
