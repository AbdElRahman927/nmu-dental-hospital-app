import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/screens/notifications/notifications_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

const _filters = ['All', 'Patients', 'Schedule', 'Students'];

const doctorNotifications = [
  NotificationItem(
    title: 'New Appointment Booked',
    message:
        'Nada Kamal booked an Initial Orthodontic Consultation for May 13 at 02:30 PM.',
    time: '5 min ago',
    icon: Icons.calendar_today_outlined,
    color: AppColors.primary,
    category: 'Patients',
  ),
  NotificationItem(
    title: 'Patient X-Ray Ready',
    message:
        'Panoramic X-Ray for patient Mahmoud Taha (ID: P-2022-0156) is ready for review.',
    time: '30 min ago',
    icon: Icons.image_outlined,
    color: Colors.blue,
    category: 'Patients',
  ),
  NotificationItem(
    title: 'Schedule Change',
    message: 'Your clinic session on Thursday has been moved to Room 302.',
    time: '2 hours ago',
    icon: Icons.swap_horiz_outlined,
    color: Colors.orange,
    category: 'Schedule',
  ),
  NotificationItem(
    title: 'Student Case Submission',
    message:
        'Ahmed Samir submitted a case report for your review — Crown Preparation.',
    time: '4 hours ago',
    icon: Icons.assignment_outlined,
    color: Colors.purple,
    isRead: true,
    category: 'Students',
  ),
  NotificationItem(
    title: 'Appointment Cancelled',
    message: 'Patient Youssef Khaled cancelled the 2:30 PM appointment.',
    time: '6 hours ago',
    icon: Icons.event_busy_outlined,
    color: Colors.red,
    isRead: true,
    category: 'Patients',
  ),
  NotificationItem(
    title: 'Weekly Schedule Published',
    message: 'Next week\'s clinic schedule has been published by the admin.',
    time: '1 day ago',
    icon: Icons.date_range_outlined,
    color: Colors.teal,
    isRead: true,
    category: 'Schedule',
  ),
  NotificationItem(
    title: 'Student Evaluation Reminder',
    message: 'You have 3 student evaluations pending for this month.',
    time: '2 days ago',
    icon: Icons.rate_review_outlined,
    color: Colors.indigo,
    isRead: true,
    category: 'Students',
  ),
];

class DoctorNotificationsScreen extends StatelessWidget {
  const DoctorNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationsScreen(
      filters: _filters,
      notifications: doctorNotifications,
    );
  }
}
