import 'package:dentist_hospital_system/auth/main_auth/drawer_handler.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_notifications_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/notification_bell.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/widgets/patient_header.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/widgets/quick_actions.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/widgets/upcoming_appointments.dart';

class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawerHandler(),
      backgroundColor: Colors.grey[100],

      appBar: BrandedAppBar(
        title: "Patient Portal",
        iconSize: 30,
        actions: [
          NotificationBell(
            notifications: patientNotifications,
            destination: (_) => const PatientNotificationsScreen(),
          ),
        ],
      ),

      body: LiveRefresh(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            PatientHeader(),

            SizedBox(height: 20),

            QuickActions(),

            SizedBox(height: 20),

            UpcomingAppointments(),
          ],
        ),
      ),
    );
  }
}
