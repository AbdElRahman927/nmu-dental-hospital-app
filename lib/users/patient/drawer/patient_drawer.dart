import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_notifications_screen.dart';

import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/help_support_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/book_appointment_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/diagnoses/diagnoses_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_appointments/screens/patient_appointments_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/patient_home_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_profile/patient_profile_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_settings/patient_settings_screen.dart';
import 'package:dentist_hospital_system/users/patient/screens/prescriptions/prescriptions_screen.dart';
import 'package:dentist_hospital_system/widgets/drawer/app_drawer.dart';
import 'package:dentist_hospital_system/widgets/drawer/drawer_menu.dart';

class PatientDrawer extends StatelessWidget {
  const PatientDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // The demo session always shows the first patient in the mock data.
    final patient = patients[0];

    return AppDrawer(
      initials: patient.initials,
      name: patient.name.toString(),
      badges: [
        DrawerBadge(
          text: "Patient",
          background: Colors.green.shade50,
          foreground: Colors.green.shade700,
        ),
      ],
      sections: [
        DrawerMenuSection(
          label: "MAIN MENU",
          items: [
            DrawerMenuItem(
              title: "Dashboard",
              icon: Icons.dashboard_outlined,
              destination: (_) => const PatientHomeScreen(),
              replaceCurrent: true,
            ),
            DrawerMenuItem(
              title: "Book Appointment",
              icon: Icons.add_circle_outline,
              destination: (_) => const BookAppointmentScreen(),
            ),
            DrawerMenuItem(
              title: "My Appointments",
              icon: Icons.calendar_month_outlined,
              destination: (_) => const PatientAppointmentsScreen(),
            ),
            DrawerMenuItem(
              title: "Prescriptions",
              icon: Icons.medical_services_outlined,
              destination: (_) => const PrescriptionsScreen(),
            ),
            DrawerMenuItem(
              title: "Diagnoses",
              icon: Icons.description_outlined,
              destination: (_) => const DiagnosesScreen(),
            ),
          ],
        ),
        DrawerMenuSection(
          label: "ACCOUNT",
          items: [
            DrawerMenuItem(
              title: "Profile",
              icon: Icons.person_outline,
              destination: (_) => const PatientProfileScreen(),
            ),
            DrawerMenuItem(
              title: "Notifications",
              icon: Icons.notifications_none,
              destination: (_) => const PatientNotificationsScreen(),
            ),
            DrawerMenuItem(
              title: "Settings",
              icon: Icons.settings_outlined,
              destination: (_) => const PatientSettingsScreen(),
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
