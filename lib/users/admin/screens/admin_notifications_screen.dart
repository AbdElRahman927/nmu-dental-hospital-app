import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/screens/notifications/notifications_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

const _filters = ['All', 'System', 'Staff', 'Appointments'];

const adminNotifications = [
  NotificationItem(
    title: 'New Doctor Registration',
    message:
        'Dr. Hany Fathy has been added to the system and is pending approval.',
    time: '2 min ago',
    icon: Icons.person_add_outlined,
    color: AppColors.primary,
    category: 'Staff',
  ),
  NotificationItem(
    title: 'System Backup Completed',
    message:
        'Daily automated backup has been completed successfully at 3:00 AM.',
    time: '1 hour ago',
    icon: Icons.cloud_done_outlined,
    color: Colors.green,
    category: 'System',
  ),
  NotificationItem(
    title: 'Appointment Overflow Alert',
    message:
        'The Orthodontics department has exceeded daily appointment capacity.',
    time: '3 hours ago',
    icon: Icons.warning_amber_outlined,
    color: Colors.orange,
    isRead: true,
    category: 'Appointments',
  ),
  NotificationItem(
    title: 'Monthly Report Ready',
    message: 'April 2026 hospital performance report is ready for review.',
    time: '5 hours ago',
    icon: Icons.assessment_outlined,
    color: Colors.blue,
    isRead: true,
    category: 'System',
  ),
  NotificationItem(
    title: 'Student Evaluation Due',
    message: '5 student evaluations are pending your approval this week.',
    time: '1 day ago',
    icon: Icons.school_outlined,
    color: Colors.purple,
    isRead: true,
    category: 'Staff',
  ),
  NotificationItem(
    title: 'Equipment Maintenance',
    message:
        'Dental Unit #3 in Clinic Room 104 is scheduled for maintenance tomorrow.',
    time: '1 day ago',
    icon: Icons.build_outlined,
    color: Colors.teal,
    isRead: true,
    category: 'System',
  ),
  NotificationItem(
    title: 'New Patient Batch Import',
    message:
        '45 new patient records have been successfully imported into the system.',
    time: '2 days ago',
    icon: Icons.people_outline,
    color: AppColors.primary,
    isRead: true,
    category: 'System',
  ),
];

class AdminNotificationsScreen extends StatelessWidget {
  const AdminNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationsScreen(
      filters: _filters,
      notifications: adminNotifications,
    );
  }
}
