import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/auth/main_auth/sign_out.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/drawer/drawer_menu.dart';
import 'package:dentist_hospital_system/widgets/drawer/drawer_tile.dart';

/// The side menu shared by every role.
///
/// Each role passes its own header details and [sections]; the layout,
/// styling and sign-out behavior are the same for everyone.
class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.initials,
    required this.name,
    required this.badges,
    required this.sections,
  });

  final String initials;
  final String name;
  final List<DrawerBadge> badges;
  final List<DrawerMenuSection> sections;

  void _open(BuildContext context, DrawerMenuItem item) {
    final destination = item.destination;
    if (destination == null) return;

    final route = MaterialPageRoute(builder: destination);
    if (item.replaceCurrent) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final divider = Divider(height: 1, color: Colors.grey[200]);

    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            _header(context),
            divider,
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                children: [
                  for (final (index, section) in sections.indexed) ...[
                    if (index > 0) ...[
                      const SizedBox(height: 8),
                      divider,
                      const SizedBox(height: 8),
                    ],
                    _sectionLabel(section.label),
                    for (final item in section.items)
                      DrawerTile(
                        text: item.title,
                        icon: _icon(item),
                        onTap: () => _open(context, item),
                      ),
                  ],
                ],
              ),
            ),
            divider,
            _signOutButton(context),
          ],
        ),
      ),
    );
  }

  Widget _icon(DrawerMenuItem item) {
    final asset = item.imageAsset;
    if (asset != null) {
      return Image.asset(asset, width: 24, color: AppColors.primary);
    }
    return Icon(item.icon, color: AppColors.primary);
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 12, 16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary,
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [for (final badge in badges) _badge(badge)],
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Close menu',
            icon: Icon(Icons.close, size: 22, color: Colors.grey[500]),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _badge(DrawerBadge badge) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: badge.background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        badge.text,
        style: TextStyle(
          fontSize: 11,
          color: badge.foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 6, top: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Colors.grey[400],
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _signOutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: InkWell(
        onTap: () => confirmSignOut(context),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout, size: 20, color: Colors.red[700]),
              const SizedBox(width: 8),
              Text(
                "Sign Out",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
