import 'package:flutter/material.dart';

/// One notification shown on a role's notifications screen.
class NotificationItem {
  const NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.color,
    required this.category,
    this.isRead = false,
  });

  final String title;
  final String message;

  /// Relative time as shown to the user, e.g. "2 min ago".
  final String time;
  final IconData icon;
  final Color color;

  /// Must match one of the screen's filter names to show up under it.
  final String category;

  /// Whether it was already read when the screen opened.
  final bool isRead;
}
