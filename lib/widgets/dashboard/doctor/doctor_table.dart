import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/screens/students/students_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/overview_grid.dart';

/// The doctor's "Your Overview": their own numbers (doctors[0]).
class DoctorTable extends StatelessWidget {
  const DoctorTable({super.key});

  @override
  Widget build(BuildContext context) {
    final doctor = doctors[0];

    return OverviewGrid(
      stats: [
        OverviewStat(
          image: "images/graduation.png",
          title: "My Students",
          value: '${doctor.numOfStudents}',
          destination: (_) => const StudentsScreen(),
        ),
        OverviewStat(
          image: "images/patient.png",
          title: "Total Patients",
          value: '${doctor.numOfPatients}',
          destination: (_) => const PatientsScreen(),
        ),
        OverviewStat(
          image: "images/calendar.png",
          title: "Appointments",
          value: '${doctor.numOfAppointments}',
          destination: (_) => const AppointmentsScreen(),
        ),
        OverviewStat(
          image: "images/diagnosis.png",
          title: "Total Diagnoses",
          value: '${appointments.length}',
        ),
      ],
    );
  }
}
