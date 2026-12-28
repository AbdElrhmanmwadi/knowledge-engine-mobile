import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Frame of every page inside a project: what the page is, which project it
/// belongs to, and the way back to the project list.
class ProjectPage extends StatelessWidget {
  const ProjectPage({
    super.key,
    required this.projectId,
    required this.title,
    required this.body,
    this.actions,
    this.bottomBar,
  });

  final int projectId;
  final String title;
  final Widget body;
  final List<Widget>? actions;

  /// Stays under [body] and fills the screen edges with its own color.
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.maybeOf(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: navigator != null && navigator.canPop()
            ? IconButton(
                tooltip: context.l10n.backToProjects,
                icon: const BackButtonIcon(),
                onPressed: navigator.pop,
              )
            : null,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(
              context.l10n.projectNumber(projectId),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelSmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        toolbarHeight: 64,
        actions: actions,
      ),
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
              top: false,
              bottom: bottomBar == null,
              child: body,
            ),
          ),
          if (bottomBar != null)
            Material(
              color: context.colors.surface,
              shape: Border(
                top: BorderSide(color: context.colors.outlineVariant),
              ),
              child: SafeArea(top: false, child: bottomBar!),
            ),
        ],
      ),
    );
  }
}

/// Scrolling page content in a readable width, with even gaps between blocks.
class PageContent extends StatelessWidget {
  const PageContent({super.key, required this.children, this.controller});

  final List<Widget> children;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.pageWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, child) in children.indexed) ...[
                if (index > 0) const SizedBox(height: AppSpacing.lg),
                child,
              ],
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
