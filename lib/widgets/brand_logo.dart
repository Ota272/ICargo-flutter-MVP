import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Стилизованный логотип «iCargo»: синяя «i» + чёрный/белый «Cargo».
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.fontSize = 26,
    this.onDark = false,
  });

  final double fontSize;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final mainColor = onDark ? Colors.white : AppColors.textPrimary;
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          height: 1.0,
        ),
        children: [
          const TextSpan(
            text: 'i',
            style: TextStyle(color: AppColors.brandBlue),
          ),
          TextSpan(
            text: 'Cargo',
            style: TextStyle(color: mainColor),
          ),
        ],
      ),
    );
  }
}
