import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';

enum BannerTone { info, success, warning, error }

/// Inline message with an icon, so its meaning never depends on colour alone.
/// Screen readers announce it when it appears.
class AppBanner extends StatelessWidget {
  const AppBanner({
    super.key,
    required this.message,
    this.tone = BannerTone.info,
    this.actionLabel,
    this.onAction,
  });

  const AppBanner.error(
    this.message, {
    super.key,
    this.actionLabel,
    this.onAction,
  }) : tone = BannerTone.error;

  final String message;
  final BannerTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final (icon, color, fill) = switch (tone) {
      BannerTone.info => (
          Icons.info_outline_rounded,
          context.colors.onPrimaryContainer,
          context.colors.primaryContainer,
        ),
      BannerTone.success => (
          Icons.check_circle_outline_rounded,
          context.status.success,
          context.status.successContainer,
        ),
      BannerTone.warning => (
          Icons.warning_amber_rounded,
          context.status.warning,
          context.status.warningContainer,
        ),
      BannerTone.error => (
          Icons.error_outline_rounded,
          context.colors.onErrorContainer,
          context.colors.errorContainer,
        ),
    };
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: fill, borderRadius: AppRadius.control),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    style: context.text.bodyMedium?.copyWith(color: color),
                  ),
                  if (actionLabel != null)
                    TextButton(
                      onPressed: onAction,
                      style: TextButton.styleFrom(
                        foregroundColor: color,
                        padding: EdgeInsets.zero,
                        alignment: AlignmentDirectional.centerStart,
                      ),
                      child: Text(actionLabel!),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
