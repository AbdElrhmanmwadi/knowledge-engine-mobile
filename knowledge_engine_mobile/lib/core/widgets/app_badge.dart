import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_banner.dart';

/// Small status label with an icon.
class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    required this.tone,
    required this.icon,
  });

  final String label;
  final BannerTone tone;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final (color, fill) = switch (tone) {
      BannerTone.info => (
          context.colors.onPrimaryContainer,
          context.colors.primaryContainer,
        ),
      BannerTone.success => (
          context.status.success,
          context.status.successContainer,
        ),
      BannerTone.warning => (
          context.status.warning,
          context.status.warningContainer,
        ),
      BannerTone.error => (
          context.colors.onErrorContainer,
          context.colors.errorContainer,
        ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: context.text.labelMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
