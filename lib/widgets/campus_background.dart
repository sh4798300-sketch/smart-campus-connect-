
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

Widget campusBackground({
  required Widget child,
  bool showImage = true,
}) {
  return Stack(
    fit: StackFit.expand,
    children: [
      Container(color: AppTheme.background),

      if (showImage)
        Image.asset(
          'assets/images/campus_blur.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(color: AppTheme.background);
          },
        ),

      if (showImage)
        Container(
          color: Colors.white.withValues(alpha: 0.90),
        ),

      child,
    ],
  );
}
