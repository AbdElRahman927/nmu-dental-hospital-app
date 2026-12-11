import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/help_support_screen.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/users/student/screens/my_student_profile_screen.dart';
import 'package:dentist_hospital_system/users/student/screens/student_dashboard.dart';
import 'package:dentist_hospital_system/users/student/screens/student_notifications_screen.dart';
import 'package:dentist_hospital_system/users/student/screens/student_settings_screen.dart';
import 'package:dentist_hospital_system/widgets/drawer/app_drawer.dart';
import 'package:dentist_hospital_system/widgets/drawer/drawer_menu.dart';

class StudentDrawer extends StatelessWidget {
  const StudentDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // The demo session always shows the first student in the mock data.
    final student = students[0];

    return AppDrawer(
      initials: student.initials,
      name: student.name.toString(),
      badges: [
        DrawerBadge(
          text: student.year.toString(),
          background: Colors.blue.shade50,
          foreground: Colors.blue.shade700,
        ),
        DrawerBadge(
          text: student.id.toString(),
          background: Colors.grey.shade100,
          foreground: Colors.grey.shade600,
        ),
      ],
      sections: [
        DrawerMenuSection(
          label: "ACADEMIC",
          items: [
            DrawerMenuItem(
              title: "Dashboard",
              icon: Icons.dashboard_outlined,
              destination: (_) => const StudentDashboard(),
              replaceCurrent: true,
            ),
            DrawerMenuItem(
              title: "My Patients",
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
              destination: (_) => const MyStudentProfileScreen(),
            ),
            DrawerMenuItem(
              title: "Notifications",
              icon: Icons.notifications_none,
              destination: (_) => const StudentNotificationsScreen(),
            ),
            DrawerMenuItem(
              title: "Settings",
              icon: Icons.settings_outlined,
              destination: (_) => const StudentSettingsScreen(),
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
