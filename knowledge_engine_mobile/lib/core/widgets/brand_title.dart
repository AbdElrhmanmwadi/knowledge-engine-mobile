import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/brand_colors.dart';

/// The Voxora mark and name, for app bars on the green field.
class BrandTitle extends StatelessWidget {
  const BrandTitle({super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        'assets/app_icon/app_icon.png',
        height: 44,
        cacheHeight: 132,
        excludeFromSemantics: true,
      ),
      Flexible(
        child: Text(
          context.l10n.appTitle,
          style: context.text.titleMedium?.copyWith(color: BrandColors.accent),
        ),
      ),
    ],
  );
}
