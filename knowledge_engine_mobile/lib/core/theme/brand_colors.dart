import 'package:flutter/material.dart';

/// The app's signature: a deep green field with lime on it, and a sheet that
/// carries the content. These are not roles a [ColorScheme] has.
@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({required this.field, required this.bubble});

  static const light = BrandColors(
    field: Color(0xFF063F3A),
    bubble: Color(0xFF063F3A),
  );

  static const dark = BrandColors(
    field: Color(0xFF06302C),
    bubble: Color(0xFF125049),
  );

  static const Color onField = Color(0xFFFFFFFF);
  static const Color onFieldMuted = Color(0xFFC4D8D4);

  /// For the one action or state that should stand out.
  static const Color accent = Color(0xFFD8F36A);
  static const Color onAccent = Color(0xFF12302C);

  /// Behind page headers and the active step of a task.
  final Color field;

  /// Behind the reader's own messages.
  final Color bubble;

  @override
  BrandColors copyWith({Color? field, Color? bubble}) =>
      BrandColors(field: field ?? this.field, bubble: bubble ?? this.bubble);

  @override
  BrandColors lerp(BrandColors? other, double t) => other == null
      ? this
      : BrandColors(
          field: Color.lerp(field, other.field, t)!,
          bubble: Color.lerp(bubble, other.bubble, t)!,
        );
}

extension BrandContext on BuildContext {
  BrandColors get brand =>
      Theme.of(this).extension<BrandColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? BrandColors.dark
          : BrandColors.light);
}
