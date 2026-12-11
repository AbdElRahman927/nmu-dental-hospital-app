import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';

/// Keeps the app at phone width when it runs in a wide window (the web
/// build on a laptop, a tablet), centered on a neutral backdrop, so every
/// screen keeps the layout it was designed for.
class AppWidthLimit extends StatelessWidget {
  const AppWidthLimit({super.key, required this.child});

  static const double maxWidth = 480;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.size.width <= maxWidth) return child;

    final width = math.min(media.size.width, maxWidth);

    return ColoredBox(
      color: AppColors.desktopBackdrop,
      child: Center(
        child: Container(
          width: width,
          decoration: const BoxDecoration(
            boxShadow: [
              BoxShadow(color: AppColors.subtleShadow, blurRadius: 24),
            ],
          ),
          child: MediaQuery(
            data: media.copyWith(size: Size(width, media.size.height)),
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}
