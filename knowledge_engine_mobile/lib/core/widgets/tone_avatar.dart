import 'package:flutter/material.dart';

import '../theme/brand_colors.dart';

/// Coloured circle in front of a list row. The same [seed] always gets the
/// same colour, which makes rows that differ only by a number easy to spot.
class ToneAvatar extends StatelessWidget {
  const ToneAvatar({super.key, required this.icon, required this.seed});

  final IconData icon;
  final int seed;

  static const _tones = [
    (BrandColors.accent, BrandColors.onAccent),
    (Color(0xFFFFD0DC), Color(0xFF6A1030)),
    (Color(0xFFBFE6F5), Color(0xFF0B3E55)),
    (Color(0xFFFFDDB0), Color(0xFF5A3200)),
    (Color(0xFFDDD5FB), Color(0xFF3A2380)),
  ];

  @override
  Widget build(BuildContext context) {
    final (fill, color) = _tones[seed.abs() % _tones.length];
    return CircleAvatar(
      radius: 24,
      backgroundColor: fill,
      foregroundColor: color,
      child: Icon(icon, size: 24, color: color),
    );
  }
}
