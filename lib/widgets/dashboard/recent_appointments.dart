import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/utils/date_format.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_list_row.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_section_card.dart';

/// The latest appointments in the hospital schedule.
class RecentAppointments extends StatelessWidget {
  const RecentAppointments({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardSectionCard(
      title: "Recent Appointments",
      onViewAll:
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
          ),
      children: [
        for (final appointment in appointments.take(3))
          DashboardListRow(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.event_note_outlined,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            title: appointment.patientName,
            subtitle: appointment.treatment ?? appointment.title ?? '',
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatDateText(appointment.date),
                  style: const TextStyle(fontSize: 12),
                ),
                Text(
                  appointment.time ?? '',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
