import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/students/students_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_list_row.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_section_card.dart';

/// Students with their performance score. On the doctor's dashboard it
/// lists the students they supervise ([supervisor]); on the admin's, the
/// first students of the hospital.
class ActiveStudents extends StatelessWidget {
  const ActiveStudents({super.key, this.supervisor});

  /// Only list this doctor's students, under "My Students".
  final String? supervisor;

  @override
  Widget build(BuildContext context) {
    final shown =
        supervisor == null
            ? students.take(3)
            : students.where((s) => s.supervisor == supervisor);

    return DashboardSectionCard(
      title: supervisor == null ? "Active Students" : "My Students",
      onViewAll:
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StudentsScreen()),
          ),
      children: [
        for (final student in shown)
          DashboardListRow(
            leading: InitialsAvatar(student.initials),
            title: student.name ?? '',
            subtitle: "${student.year} • Active ${student.lastActive}",
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.trending_up, color: Colors.green, size: 18),
                const SizedBox(width: 4),
                Text(
                  "${student.performance}%",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
