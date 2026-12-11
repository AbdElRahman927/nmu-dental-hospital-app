import 'package:dentist_hospital_system/auth/main_auth/app_session.dart';
import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/patient_home_screen.dart';
import 'package:dentist_hospital_system/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/app_width_limit.dart';
import 'package:flutter/services.dart';
import 'package:dentist_hospital_system/auth/main_auth/login_screen.dart';

import 'package:dentist_hospital_system/users/admin/screens/admin_dashboard.dart';
import 'package:dentist_hospital_system/users/doctor/screens/doctor_dashboard.dart';
import 'package:dentist_hospital_system/users/student/screens/student_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final isLoggedIn = await SessionManager.isLoggedIn();
  final role = await SessionManager.getUserRole();

  AppSession.currentRole = role;

  runApp(MyApp(isLoggedIn: isLoggedIn, role: role));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final UserRole? role;

  const MyApp({super.key, required this.isLoggedIn, required this.role});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NMU Dental Hospital',
      theme: AppTheme.light,
      builder: (context, child) => AppWidthLimit(child: child!),
      home: _getStartScreen(),
    );
  }

  Widget _getStartScreen() {
    if (!isLoggedIn || role == null) {
      return const LoginScreen();
    }

    switch (role!) {
      case UserRole.admin:
        return const AdminDashboard();
      case UserRole.doctor:
        return const DoctorDashboard();
      case UserRole.student:
        return const StudentDashboard();
      case UserRole.patient:
        return const PatientHomeScreen();
    }
  }
}
