import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';

/// Pull down to refresh, as on any screen that shows server data. The
/// demo has nothing to fetch, so it only takes the time a request would.
class LiveRefresh extends StatelessWidget {
  const LiveRefresh({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: Colors.white,
      onRefresh: () => Future.delayed(const Duration(milliseconds: 800)),
      child: child,
    );
  }
}
