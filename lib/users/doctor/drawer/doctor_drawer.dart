import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/help_support_screen.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/screens/students/students_screen.dart';
import 'package:dentist_hospital_system/users/doctor/screens/doctor_dashboard.dart';
import 'package:dentist_hospital_system/users/doctor/screens/doctor_notifications_screen.dart';
import 'package:dentist_hospital_system/users/doctor/screens/doctor_settings_screen.dart';
import 'package:dentist_hospital_system/users/doctor/screens/my_doctor_profile_screen.dart';
import 'package:dentist_hospital_system/widgets/drawer/app_drawer.dart';
import 'package:dentist_hospital_system/widgets/drawer/drawer_menu.dart';

class DoctorDrawer extends StatelessWidget {
  const DoctorDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // The demo session always shows the first doctor in the mock data.
    final doctor = doctors[0];

    return AppDrawer(
      initials: doctor.initials,
      name: doctor.name.toString(),
      badges: [
        DrawerBadge(
          text: doctor.specialization.toString(),
          background: Colors.blue.shade50,
          foreground: Colors.blue.shade700,
        ),
      ],
      sections: [
        DrawerMenuSection(
          label: "CLINICAL",
          items: [
            DrawerMenuItem(
              title: "Dashboard",
              icon: Icons.dashboard_outlined,
              destination: (_) => const DoctorDashboard(),
              replaceCurrent: true,
            ),
            DrawerMenuItem(
              title: "My Students",
              imageAsset: "images/graduation.png",
              destination: (_) => const StudentsScreen(),
            ),
            DrawerMenuItem(
              title: "Patients",
              icon: Icons.people_outline,
              destination: (_) => const PatientsScreen(),
            ),
            DrawerMenuItem(
              title: "Appointments",
              icon: Icons.calendar_month_outlined,
              destination: (_) => const AppointmentsScreen(),
            ),
          ],
        ),
        DrawerMenuSection(
          label: "ACCOUNT",
          items: [
            DrawerMenuItem(
              title: "My Profile",
              icon: Icons.person_outline,
              destination: (_) => const MyDoctorProfileScreen(),
            ),
            DrawerMenuItem(
              title: "Notifications",
              icon: Icons.notifications_none,
              destination: (_) => const DoctorNotificationsScreen(),
            ),
            DrawerMenuItem(
              title: "Settings",
              icon: Icons.settings_outlined,
              destination: (_) => const DoctorSettingsScreen(),
            ),
            DrawerMenuItem(
              title: "Help & Support",
              icon: Icons.help_outline,
              destination: (_) => const HelpSupportScreen(),
            ),
          ],
        ),
      ],
    );
  }
}
