import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/doctors/doctors_screen.dart';
import 'package:dentist_hospital_system/screens/help_support_screen.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/screens/students/students_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/users/admin/screens/admin_dashboard.dart';
import 'package:dentist_hospital_system/users/admin/screens/admin_notifications_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/admin_settings_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/my_admin_profile_screen.dart';
import 'package:dentist_hospital_system/widgets/drawer/app_drawer.dart';
import 'package:dentist_hospital_system/widgets/drawer/drawer_menu.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDrawer(
      initials: adminInitials,
      name: adminName,
      badges: [
        DrawerBadge(
          text: "Admin",
          background: AppColors.primary.withValues(alpha: 0.1),
          foreground: AppColors.primary,
        ),
      ],
      sections: [
        DrawerMenuSection(
          label: "MAIN MENU",
          items: [
            DrawerMenuItem(
              title: "Dashboard",
              icon: Icons.dashboard_outlined,
              destination: (_) => const AdminDashboard(),
              replaceCurrent: true,
            ),
            DrawerMenuItem(
              title: "Doctors",
              imageAsset: "images/doctor.png",
              destination: (_) => const DoctorsScreen(),
            ),
            DrawerMenuItem(
              title: "Students",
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
              destination: (_) => const MyAdminProfileScreen(),
            ),
            DrawerMenuItem(
              title: "Notifications",
              icon: Icons.notifications_none,
              destination: (_) => const AdminNotificationsScreen(),
            ),
            DrawerMenuItem(
              title: "Settings",
              icon: Icons.settings_outlined,
              destination: (_) => const AdminSettingsScreen(),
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
