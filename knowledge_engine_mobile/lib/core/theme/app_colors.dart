import 'package:flutter/material.dart';

import 'brand_colors.dart';

/// Colour tokens for text, surfaces and controls. See [BrandColors] for the
/// green field and its lime accent.
///
/// Widgets should read colours from the theme (`context.colors`,
/// `context.status`) so that both themes stay correct.
abstract final class AppColors {
  static const light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF063F3A),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE1EFEB),
    onPrimaryContainer: Color(0xFF063F3A),
    secondary: Color(0xFFD8F36A),
    onSecondary: Color(0xFF12302C),
    secondaryContainer: Color(0xFFD8F36A),
    onSecondaryContainer: Color(0xFF12302C),
    error: Color(0xFFB42318),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFDECEA),
    onErrorContainer: Color(0xFF8F1B12),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF10201E),
    onSurfaceVariant: Color(0xFF4E625F),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFFFFFF),
    surfaceContainer: Color(0xFFF0F5F3),
    surfaceContainerHigh: Color(0xFFFFFFFF),
    surfaceContainerHighest: Color(0xFFE2EAE7),
    outline: Color(0xFF7A8F8B),
    outlineVariant: Color(0xFFDEE7E4),
    inverseSurface: Color(0xFF10201E),
    onInverseSurface: Color(0xFFFFFFFF),
    inversePrimary: Color(0xFFD8F36A),
    surfaceTint: Colors.transparent,
  );

  static const dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFD8F36A),
    onPrimary: Color(0xFF12302C),
    primaryContainer: Color(0xFF1C3B37),
    onPrimaryContainer: Color(0xFFD5EDE8),
    secondary: Color(0xFFD8F36A),
    onSecondary: Color(0xFF12302C),
    secondaryContainer: Color(0xFFD8F36A),
    onSecondaryContainer: Color(0xFF12302C),
    error: Color(0xFFFF9A90),
    onError: Color(0xFF3B0A06),
    errorContainer: Color(0xFF451B18),
    onErrorContainer: Color(0xFFFFC9C3),
    surface: Color(0xFF0E1716),
    onSurface: Color(0xFFE8F1EF),
    onSurfaceVariant: Color(0xFFA4B8B4),
    surfaceContainerLowest: Color(0xFF090F0E),
    surfaceContainerLow: Color(0xFF0E1716),
    surfaceContainer: Color(0xFF182523),
    surfaceContainerHigh: Color(0xFF182523),
    surfaceContainerHighest: Color(0xFF263633),
    outline: Color(0xFF728985),
    outlineVariant: Color(0xFF263633),
    inverseSurface: Color(0xFFE8F1EF),
    onInverseSurface: Color(0xFF10201E),
    inversePrimary: Color(0xFF063F3A),
    surfaceTint: Colors.transparent,
  );
}

/// Success and warning colours, which [ColorScheme] does not have.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
  });

  static const light = StatusColors(
    success: Color(0xFF12704E),
    successContainer: Color(0xFFE4F4EC),
    warning: Color(0xFF875400),
    warningContainer: Color(0xFFFDF2D9),
  );

  static const dark = StatusColors(
    success: Color(0xFF6FD3A6),
    successContainer: Color(0xFF12332A),
    warning: Color(0xFFF0BF66),
    warningContainer: Color(0xFF3A2C10),
  );

  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;

  @override
  StatusColors copyWith({
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
  }) => StatusColors(
    success: success ?? this.success,
    successContainer: successContainer ?? this.successContainer,
    warning: warning ?? this.warning,
    warningContainer: warningContainer ?? this.warningContainer,
  );

  @override
  StatusColors lerp(StatusColors? other, double t) => other == null
      ? this
      : StatusColors(
          success: Color.lerp(success, other.success, t)!,
          successContainer: Color.lerp(
            successContainer,
            other.successContainer,
            t,
          )!,
          warning: Color.lerp(warning, other.warning, t)!,
          warningContainer: Color.lerp(
            warningContainer,
            other.warningContainer,
            t,
          )!,
        );
}

extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  StatusColors get status =>
      Theme.of(this).extension<StatusColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? StatusColors.dark
          : StatusColors.light);
}
