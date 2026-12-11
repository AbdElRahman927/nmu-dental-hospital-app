import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/doctors/doctors_screen.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/screens/students/students_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/overview_grid.dart';

/// The admin's "Hospital Overview": hospital-wide totals.
class AdminTable extends StatelessWidget {
  const AdminTable({super.key});

  @override
  Widget build(BuildContext context) {
    return OverviewGrid(
      stats: [
        OverviewStat(
          image: "images/doctor.png",
          title: "Total Doctors",
          value: '${doctors.length}',
          destination: (_) => const DoctorsScreen(),
        ),
        OverviewStat(
          image: "images/graduation.png",
          title: "Total Students",
          value: '${students.length}',
          destination: (_) => const StudentsScreen(),
        ),
        OverviewStat(
          image: "images/patient.png",
          title: "Total Patients",
          value: '${patients.length}',
          destination: (_) => const PatientsScreen(),
        ),
        OverviewStat(
          image: "images/calendar.png",
          title: "Appointments",
          value: '${appointments.length}',
          destination: (_) => const AppointmentsScreen(),
        ),
      ],
    );
  }
}
