import 'package:dentist_hospital_system/auth/main_auth/drawer_handler.dart';
import 'package:flutter/material.dart';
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

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Patient Portal",
          style: TextStyle(
            color: Color(0xff931A23),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          PatientHeader(),

          SizedBox(height: 20),

          QuickActions(),

          SizedBox(height: 20),

          UpcomingAppointments(),
        ],
      ),
    );
  }
}
