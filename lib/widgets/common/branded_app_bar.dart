import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';

/// White app bar with the hospital logo and a title in the brand color.
/// Used by every screen of the app.
class BrandedAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BrandedAppBar({
    super.key,
    required this.title,
    this.actions,
    this.iconSize = 28,
  });

  final String title;
  final List<Widget>? actions;
  final double iconSize;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 5,
      backgroundColor: Colors.white,
      shadowColor: Colors.black,
      surfaceTintColor: Colors.white,
      iconTheme: IconThemeData(size: iconSize),
      title: Row(
        children: [
          Image.asset(
            "images/hospital.png",
            scale: 12,
            color: AppColors.primary,
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      ),
      actions: actions,
    );
  }
}
