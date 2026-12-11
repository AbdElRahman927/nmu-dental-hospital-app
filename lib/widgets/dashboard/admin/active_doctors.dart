import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/doctors/doctors_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_list_row.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_section_card.dart';

/// The doctors seen most recently, on the admin dashboard.
class ActiveDoctors extends StatelessWidget {
  const ActiveDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardSectionCard(
      title: "Active Doctors",
      onViewAll:
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DoctorsScreen()),
          ),
      children: [
        for (final doctor in doctors.take(3))
          DashboardListRow(
            leading: InitialsAvatar(doctor.initials),
            title: doctor.name ?? '',
            subtitle: doctor.specialization ?? '',
            trailing: Text(
              doctor.lastActive ?? '',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ),
      ],
    );
  }
}
