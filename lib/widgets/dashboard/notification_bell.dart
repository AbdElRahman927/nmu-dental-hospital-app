import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

/// The bell in a home screen's app bar: shows how many notifications are
/// unread and opens the role's notifications screen.
class NotificationBell extends StatelessWidget {
  const NotificationBell({
    super.key,
    required this.notifications,
    required this.destination,
  });

  final List<NotificationItem> notifications;
  final WidgetBuilder destination;

  @override
  Widget build(BuildContext context) {
    final unread = notifications.where((n) => !n.isRead).length;

    return IconButton(
      tooltip: 'Notifications',
      onPressed:
          () =>
              Navigator.push(context, MaterialPageRoute(builder: destination)),
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text('$unread'),
        backgroundColor: AppColors.primary,
        child: const Icon(
          Icons.notifications_none,
          color: AppColors.primary,
          size: 26,
        ),
      ),
    );
  }
}
