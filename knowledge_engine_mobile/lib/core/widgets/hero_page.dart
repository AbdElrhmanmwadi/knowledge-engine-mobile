import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/brand_colors.dart';

/// A page outside a project: a large message on the green field, then a sheet
/// with the content. Both scroll together, so a small screen loses nothing.
class HeroPage extends StatelessWidget {
  const HeroPage({
    super.key,
    this.appBar,
    required this.hero,
    required this.child,
    this.onRefresh,
    this.maxWidth = AppSpacing.pageWidth,
  });

  final PreferredSizeWidget? appBar;
  final Widget hero;
  final Widget child;
  final RefreshCallback? onRefresh;
  final double maxWidth;

  Widget _centered(Widget child, {double bottom = 0}) => SafeArea(
    top: false,
    bottom: bottom > 0,
    child: Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.fromLTRB(AppSpacing.xl, 0, AppSpacing.xl, bottom),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final scroll = CustomScrollView(
      physics: onRefresh == null
          ? const ClampingScrollPhysics()
          : const AlwaysScrollableScrollPhysics(
              parent: ClampingScrollPhysics(),
            ),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            child: _centered(hero),
          ),
        ),
        DecoratedSliver(
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: AppRadius.sheet,
          ),
          sliver: SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xl),
                  child: _centered(child, bottom: AppSpacing.xl),
                ),
              ),
              // Carries the sheet down to the end of a tall screen.
              const SliverFillRemaining(
                hasScrollBody: false,
                child: SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ],
    );
    return Scaffold(
      backgroundColor: context.brand.field,
      appBar: appBar,
      body: onRefresh == null
          ? scroll
          : RefreshIndicator(onRefresh: onRefresh!, child: scroll),
    );
  }
}
