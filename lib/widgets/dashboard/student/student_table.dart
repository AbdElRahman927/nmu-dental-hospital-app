import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/overview_grid.dart';

/// The student's "Your Overview": their own numbers (students[0]).
class StudentTable extends StatelessWidget {
  const StudentTable({super.key});

  @override
  Widget build(BuildContext context) {
    final student = students[0];

    return OverviewGrid(
      stats: [
        OverviewStat(
          image: "images/patient.png",
          title: "My Patients",
          value: '${student.numOfPatients}',
          destination: (_) => const PatientsScreen(),
        ),
        OverviewStat(
          image: "images/calendar.png",
          title: "Appointments",
          value: '${student.numOfAppointments}',
          destination: (_) => const AppointmentsScreen(),
        ),
        OverviewStat(
          image: "images/badge.png",
          title: "Cases Done",
          value: '$studentCasesDone',
        ),
        OverviewStat(
          image: "images/diagnosis.png",
          title: "Total Diagnoses",
          value: '${student.numOfAppointments}',
        ),
      ],
    );
  }
}
