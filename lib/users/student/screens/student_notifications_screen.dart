import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/screens/notifications/notifications_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

const _filters = ['All', 'Academic', 'Clinical', 'General'];

const studentNotifications = [
  NotificationItem(
    title: 'Case Report Approved',
    message:
        'Dr. Ahmed Hassan approved your Crown Preparation case report. Great work!',
    time: '10 min ago',
    icon: Icons.check_circle_outline,
    color: Colors.green,
    category: 'Clinical',
  ),
  NotificationItem(
    title: 'New Clinical Session Assigned',
    message:
        'You have been assigned to Clinic Room 302 for Thursday\'s session.',
    time: '1 hour ago',
    icon: Icons.medical_services_outlined,
    color: AppColors.primary,
    category: 'Clinical',
  ),
  NotificationItem(
    title: 'Exam Schedule Published',
    message:
        'The final practical exam schedule for Prosthodontics has been published.',
    time: '3 hours ago',
    icon: Icons.event_note_outlined,
    color: Colors.blue,
    category: 'Academic',
  ),
  NotificationItem(
    title: 'Patient Assignment',
    message:
        'You have been assigned a new patient: Mahmoud Taha — Orthodontic case.',
    time: '5 hours ago',
    icon: Icons.person_add_outlined,
    color: Colors.purple,
    isRead: true,
    category: 'Clinical',
  ),
  NotificationItem(
    title: 'Attendance Reminder',
    message:
        'You have 2 absences this month. Please maintain your attendance record.',
    time: '1 day ago',
    icon: Icons.warning_amber_outlined,
    color: Colors.orange,
    isRead: true,
    category: 'Academic',
  ),
  NotificationItem(
    title: 'Evaluation Feedback',
    message:
        'Dr. Ahmed Hassan left feedback on your clinical performance evaluation.',
    time: '2 days ago',
    icon: Icons.rate_review_outlined,
    color: Colors.teal,
    isRead: true,
    category: 'Academic',
  ),
  NotificationItem(
    title: 'Hospital Announcement',
    message: 'The hospital will be closed on May 15th for maintenance.',
    time: '3 days ago',
    icon: Icons.campaign_outlined,
    color: Colors.indigo,
    isRead: true,
    category: 'General',
  ),
];

class StudentNotificationsScreen extends StatelessWidget {
  const StudentNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationsScreen(
      filters: _filters,
      notifications: studentNotifications,
    );
  }
}
