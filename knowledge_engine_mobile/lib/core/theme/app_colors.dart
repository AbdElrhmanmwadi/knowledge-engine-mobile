import 'package:flutter/material.dart';

/// Colour tokens. The light values are the same ones the web dashboard uses.
///
/// Widgets should read colours from the theme (`context.colors`,
/// `context.status`) so that both themes stay correct.
abstract final class AppColors {
  static const light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF2458D6),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE9EFFC),
    onPrimaryContainer: Color(0xFF1C47B0),
    secondary: Color(0xFF2458D6),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE9EFFC),
    onSecondaryContainer: Color(0xFF1C47B0),
    error: Color(0xFFB42318),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFDECEA),
    onErrorContainer: Color(0xFF8F1B12),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF16202E),
    onSurfaceVariant: Color(0xFF526072),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF6F7F9),
    surfaceContainer: Color(0xFFF1F3F6),
    surfaceContainerHigh: Color(0xFFFFFFFF),
    surfaceContainerHighest: Color(0xFFE7EAEF),
    outline: Color(0xFF828D9C),
    outlineVariant: Color(0xFFDFE3E9),
    inverseSurface: Color(0xFF16202E),
    onInverseSurface: Color(0xFFFFFFFF),
    inversePrimary: Color(0xFF9DB9FF),
    surfaceTint: Colors.transparent,
  );

  static const dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF8FB0FF),
    onPrimary: Color(0xFF0B1A3A),
    primaryContainer: Color(0xFF1D2C4D),
    onPrimaryContainer: Color(0xFFC2D4FF),
    secondary: Color(0xFF8FB0FF),
    onSecondary: Color(0xFF0B1A3A),
    secondaryContainer: Color(0xFF1D2C4D),
    onSecondaryContainer: Color(0xFFC2D4FF),
    error: Color(0xFFFF9A90),
    onError: Color(0xFF3B0A06),
    errorContainer: Color(0xFF451B18),
    onErrorContainer: Color(0xFFFFC9C3),
    surface: Color(0xFF171E28),
    onSurface: Color(0xFFE8EDF4),
    onSurfaceVariant: Color(0xFFA3B1C2),
    surfaceContainerLowest: Color(0xFF0B1016),
    surfaceContainerLow: Color(0xFF0F141B),
    surfaceContainer: Color(0xFF1F2834),
    surfaceContainerHigh: Color(0xFF1C2430),
    surfaceContainerHighest: Color(0xFF2A3542),
    outline: Color(0xFF728297),
    outlineVariant: Color(0xFF2A3542),
    inverseSurface: Color(0xFFE8EDF4),
    onInverseSurface: Color(0xFF16202E),
    inversePrimary: Color(0xFF2458D6),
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
  }) =>
      StatusColors(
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
          successContainer:
              Color.lerp(successContainer, other.successContainer, t)!,
          warning: Color.lerp(warning, other.warning, t)!,
          warningContainer:
              Color.lerp(warningContainer, other.warningContainer, t)!,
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
