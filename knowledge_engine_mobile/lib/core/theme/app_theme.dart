import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/directional_icon.dart';
import 'app_colors.dart';
import 'app_icons.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'brand_colors.dart';

/// Builds the light and dark themes from one set of rules.
abstract final class AppTheme {
  static const String fontFamily = 'Plex';

  static ThemeData lightTheme() =>
      _build(AppColors.light, StatusColors.light, BrandColors.light);
  static ThemeData darkTheme() =>
      _build(AppColors.dark, StatusColors.dark, BrandColors.dark);

  static TextTheme _text(ColorScheme colors) {
    TextStyle style(
      double size,
      FontWeight weight, {
      double height = 1.5,
      Color? color,
    }) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: 0,
      color: color ?? colors.onSurface,
    );

    const regular = FontWeight.w400;
    const semi = FontWeight.w600;
    return TextTheme(
      displayLarge: style(32, FontWeight.w700, height: 1.3),
      displayMedium: style(30, FontWeight.w700, height: 1.35),
      displaySmall: style(24, FontWeight.w700, height: 1.35),
      headlineLarge: style(28, FontWeight.w700, height: 1.3),
      headlineMedium: style(24, FontWeight.w700, height: 1.35),
      headlineSmall: style(20, semi, height: 1.4),
      titleLarge: style(18, semi, height: 1.4),
      titleMedium: style(16, semi, height: 1.45),
      titleSmall: style(14, semi, height: 1.45),
      bodyLarge: style(16, regular, height: 1.6),
      bodyMedium: style(15, regular, height: 1.55),
      bodySmall: style(13, regular, color: colors.onSurfaceVariant),
      labelLarge: style(15, semi, height: 1.4),
      labelMedium: style(13, FontWeight.w500, height: 1.4),
      labelSmall: style(12, FontWeight.w500, height: 1.4),
    );
  }

  static ThemeData _build(
    ColorScheme colors,
    StatusColors status,
    BrandColors brand,
  ) {
    final text = _text(colors);
    const buttonSize = Size(64, 52);
    const buttonPadding = EdgeInsets.symmetric(horizontal: 24, vertical: 12);
    const buttonShape = StadiumBorder();
    final disabledFill = colors.surfaceContainerHighest;

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: AppRadius.control,
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: colors.brightness,
      colorScheme: colors,
      extensions: [status, brand],
      fontFamily: fontFamily,
      textTheme: text,
      primaryTextTheme: text,
      scaffoldBackgroundColor: colors.surface,
      canvasColor: colors.surface,
      cardColor: colors.surfaceContainer,
      dividerColor: colors.outlineVariant,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: brand.field,
        foregroundColor: BrandColors.onField,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.headlineMedium!.copyWith(
          color: BrandColors.onField,
        ),
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => const DirectionalIcon(AppIcons.back),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        elevation: 0,
        height: 72,
        indicatorColor: BrandColors.accent,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelSmall!.copyWith(
            color: states.contains(WidgetState.selected)
                ? colors.primary
                : colors.onSurfaceVariant,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 24,
            color: states.contains(WidgetState.selected)
                ? BrandColors.onAccent
                : colors.onSurfaceVariant,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: brand.field,
        indicatorColor: BrandColors.accent,
        selectedIconTheme: const IconThemeData(color: BrandColors.onAccent),
        unselectedIconTheme: const IconThemeData(
          color: BrandColors.onFieldMuted,
        ),
        selectedLabelTextStyle: text.labelSmall!.copyWith(
          color: BrandColors.onField,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelTextStyle: text.labelSmall!.copyWith(
          color: BrandColors.onFieldMuted,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: text.labelLarge,
          disabledBackgroundColor: disabledFill,
          disabledForegroundColor: colors.onSurfaceVariant,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              minimumSize: buttonSize,
              padding: buttonPadding,
              shape: buttonShape,
              backgroundColor: colors.surface,
              foregroundColor: colors.onSurface,
              textStyle: text.labelLarge,
              disabledForegroundColor: colors.onSurfaceVariant,
              disabledBackgroundColor: disabledFill,
            ).copyWith(
              side: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.disabled)
                    ? BorderSide.none
                    : BorderSide(color: colors.outline),
              ),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(AppSpacing.touch, AppSpacing.touch),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size.square(AppSpacing.touch),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(buttonSize),
          shape: const WidgetStatePropertyAll(buttonShape),
          textStyle: WidgetStatePropertyAll(text.labelLarge),
          side: WidgetStatePropertyAll(BorderSide(color: colors.outline)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: border(colors.outline),
        enabledBorder: border(colors.outline),
        disabledBorder: border(colors.outlineVariant),
        focusedBorder: border(colors.primary, 2),
        errorBorder: border(colors.error),
        focusedErrorBorder: border(colors.error, 2),
        hintStyle: text.bodyMedium!.copyWith(color: colors.onSurfaceVariant),
        labelStyle: text.bodyMedium!.copyWith(color: colors.onSurfaceVariant),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (states) => text.bodyMedium!.copyWith(
            color: states.contains(WidgetState.error)
                ? colors.error
                : states.contains(WidgetState.focused)
                ? colors.primary
                : colors.onSurfaceVariant,
          ),
        ),
        helperStyle: text.bodySmall,
        errorStyle: text.bodySmall!.copyWith(color: colors.error),
        helperMaxLines: 3,
        errorMaxLines: 3,
        prefixIconColor: colors.onSurfaceVariant,
        suffixIconColor: colors.onSurfaceVariant,
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colors.onSurfaceVariant,
        titleTextStyle: text.titleMedium,
        subtitleTextStyle: text.bodySmall,
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: colors.onSurfaceVariant,
        collapsedIconColor: colors.onSurfaceVariant,
        textColor: colors.onSurface,
        collapsedTextColor: colors.onSurface,
      ),
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.lg)),
        ),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium!.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        showDragHandle: true,
        dragHandleColor: colors.outline,
        constraints: const BoxConstraints(maxWidth: AppSpacing.pageWidth),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colors.surface,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: colors.outlineVariant),
        ),
        textStyle: text.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.inverseSurface,
        contentTextStyle: text.bodyMedium!.copyWith(
          color: colors.onInverseSurface,
        ),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.control),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        linearTrackColor: colors.surfaceContainerHighest,
      ),
    );
  }
}
