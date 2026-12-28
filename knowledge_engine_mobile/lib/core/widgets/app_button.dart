import 'package:flutter/material.dart';

import '../theme/brand_colors.dart';

/// [accent] is the lime button for the green field.
enum AppButtonKind { primary, accent, secondary, text, danger }

/// The app's button. While [loading] it is disabled and shows progress next to
/// its label, so the label should say what is happening ("Uploading…").
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.kind = AppButtonKind.primary,
    this.loading = false,
    this.expand = false,
  });

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonKind kind;
  final bool loading;

  /// Take the full available width.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final leading = loading
        ? SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: kind == AppButtonKind.accent
                  ? BrandColors.onAccent
                  : colors.onSurfaceVariant,
            ),
          )
        : icon == null
        ? null
        : Icon(icon, size: 20);
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leading != null) ...[leading, const SizedBox(width: 8)],
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
    final action = loading ? null : onPressed;
    final button = switch (kind) {
      AppButtonKind.primary => FilledButton(onPressed: action, child: child),
      AppButtonKind.accent => FilledButton(
        onPressed: action,
        style: FilledButton.styleFrom(
          backgroundColor: BrandColors.accent,
          foregroundColor: BrandColors.onAccent,
          disabledBackgroundColor: const Color(0xFFB4CB5F),
          disabledForegroundColor: BrandColors.onAccent,
        ),
        child: child,
      ),
      AppButtonKind.secondary => OutlinedButton(
        onPressed: action,
        child: child,
      ),
      AppButtonKind.text => TextButton(onPressed: action, child: child),
      AppButtonKind.danger => FilledButton(
        onPressed: action,
        style: FilledButton.styleFrom(
          backgroundColor: colors.error,
          foregroundColor: colors.onError,
        ),
        child: child,
      ),
    };
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
