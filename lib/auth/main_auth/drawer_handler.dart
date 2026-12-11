import 'package:dentist_hospital_system/users/admin/drawer/admin_drawer.dart';
import 'package:dentist_hospital_system/users/doctor/drawer/doctor_drawer.dart';
import 'package:dentist_hospital_system/users/patient/drawer/patient_drawer.dart';
import 'package:dentist_hospital_system/users/student/drawer/student_drawer.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/auth/main_auth/app_session.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';

class AppDrawerHandler extends StatelessWidget {
  const AppDrawerHandler({super.key});

  @override
  Widget build(BuildContext context) {
    final role = AppSession.currentRole;

    switch (role) {
      case UserRole.admin:
        return AdminDrawer();

      case UserRole.doctor:
        return DoctorDrawer();

      case UserRole.student:
        return StudentDrawer();
      case UserRole.patient:
        return PatientDrawer();

      default:
        return const SizedBox();
    }
  }
}
