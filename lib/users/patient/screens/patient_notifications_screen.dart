import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/screens/notifications/notifications_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

const _filters = ['All', 'Appointments', 'Prescriptions', 'Results', 'General'];

const patientNotifications = [
  NotificationItem(
    title: 'X-Ray Sent to Your Doctor',
    message:
        'Your panoramic X-ray from today\'s visit is ready and has been sent to Dr. Ahmed Hassan for review.',
    time: '30 min ago',
    icon: Icons.image_outlined,
    color: Colors.blue,
    category: 'Results',
  ),
  NotificationItem(
    title: 'Appointment Today',
    message:
        'Your orthodontic follow-up with Dr. Ahmed Hassan is today at 10:00 AM in Orthodontics Clinic - Room 101.',
    time: '1 hour ago',
    icon: Icons.calendar_today_outlined,
    color: AppColors.primary,
    category: 'Appointments',
  ),
  NotificationItem(
    title: 'Medication Reminder',
    message:
        'Take your antibiotic twice daily until 10 May (prescription PR-002, Root Canal Care).',
    time: '3 hours ago',
    icon: Icons.medication_outlined,
    color: Colors.orange,
    category: 'Prescriptions',
  ),
  NotificationItem(
    title: 'Appointment Confirmed',
    message:
        'Your periodontal check-up with Dr. Nadia Farouk on 20 May at 12:00 PM is confirmed.',
    time: '1 day ago',
    icon: Icons.event_available_outlined,
    color: Colors.green,
    isRead: true,
    category: 'Appointments',
  ),
  NotificationItem(
    title: 'Hospital Announcement',
    message: 'The hospital will be closed on May 15th for maintenance.',
    time: '3 days ago',
    icon: Icons.campaign_outlined,
    color: Colors.teal,
    isRead: true,
    category: 'General',
  ),
  NotificationItem(
    title: 'New Prescription',
    message:
        'Dr. Karim Youssef issued prescription PR-002 after your root canal treatment.',
    time: '8 days ago',
    icon: Icons.receipt_long_outlined,
    color: Colors.purple,
    isRead: true,
    category: 'Prescriptions',
  ),
];

class PatientNotificationsScreen extends StatelessWidget {
  const PatientNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationsScreen(
      filters: _filters,
      notifications: patientNotifications,
    );
  }
}
