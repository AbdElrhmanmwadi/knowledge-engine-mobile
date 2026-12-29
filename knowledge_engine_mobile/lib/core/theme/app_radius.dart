import 'package:flutter/widgets.dart';

/// Corner radii. Buttons are pills and need none.
abstract final class AppRadius {
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  static const BorderRadius control = BorderRadius.all(Radius.circular(md));
  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));

  /// Content that rises over the green field.
  static const BorderRadius sheet = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
}
