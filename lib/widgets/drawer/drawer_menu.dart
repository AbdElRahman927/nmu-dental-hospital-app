import 'package:flutter/material.dart';

/// One entry in the side menu.
///
/// Give either an [icon] or an [imageAsset]. When [destination] is null the
/// entry is a placeholder that does nothing when tapped.
class DrawerMenuItem {
  const DrawerMenuItem({
    required this.title,
    this.icon,
    this.imageAsset,
    this.destination,
    this.replaceCurrent = false,
  }) : assert(icon != null || imageAsset != null);

  final String title;
  final IconData? icon;
  final String? imageAsset;
  final WidgetBuilder? destination;

  /// Replace the current screen instead of pushing on top of it.
  /// Used for the role's home screen.
  final bool replaceCurrent;
}

/// A titled group of menu entries, such as "MAIN MENU" or "ACCOUNT".
class DrawerMenuSection {
  const DrawerMenuSection({required this.label, required this.items});

  final String label;
  final List<DrawerMenuItem> items;
}

/// A small colored label under the user's name in the drawer header.
class DrawerBadge {
  const DrawerBadge({
    required this.text,
    required this.background,
    required this.foreground,
  });

  final String text;
  final Color background;
  final Color foreground;
}
