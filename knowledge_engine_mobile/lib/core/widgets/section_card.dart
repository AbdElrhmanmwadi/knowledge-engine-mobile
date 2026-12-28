import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// A titled block of a page.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    this.title,
    this.subtitle,
    this.trailing,
    required this.child,
  });

  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(title!, style: context.text.titleMedium),
                    ),
                  ),
                  ?trailing,
                ],
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(subtitle!, style: context.text.bodySmall),
              ],
              // A button beside the title already brings its own space.
              SizedBox(
                height: trailing == null || subtitle != null
                    ? AppSpacing.lg
                    : AppSpacing.xs,
              ),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

/// Collapsed settings or details that most people never need.
class MoreOptions extends StatelessWidget {
  const MoreOptions({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.icon = Icons.tune_rounded,
    this.initiallyExpanded = false,
    this.onChanged,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final List<Widget> children;
  final bool initiallyExpanded;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(
          top: AppSpacing.sm,
          bottom: AppSpacing.sm,
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        maintainState: true,
        initiallyExpanded: initiallyExpanded,
        onExpansionChanged: onChanged,
        leading: Icon(icon, size: 20),
        title: Text(title, style: context.text.titleSmall),
        subtitle: subtitle == null
            ? null
            : Text(subtitle!, style: context.text.bodySmall),
        children: children,
      ),
    );
  }
}
