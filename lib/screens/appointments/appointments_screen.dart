import 'package:dentist_hospital_system/auth/main_auth/drawer_handler.dart';
import 'package:dentist_hospital_system/screens/appointments/appointment_modal_sheet.dart';
import 'package:dentist_hospital_system/screens/appointments/model/appointment_model.dart';
import 'package:dentist_hospital_system/screens/appointments/model/appointment_filters.dart';
import 'package:dentist_hospital_system/widgets/common/empty_state.dart';
import 'package:dentist_hospital_system/screens/appointments/widgets/appointment_card.dart';
import 'package:dentist_hospital_system/screens/appointments/widgets/appointment_filter.dart';
import 'package:dentist_hospital_system/widgets/common/app_search_field.dart';
import 'package:dentist_hospital_system/screens/appointments/widgets/appointment_stats_row.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  int selectedFilter = 0;
  String searchQuery = '';

  static const filters = [
    'All',
    'Scheduled',
    'Confirmed',
    'In Progress',
    'Completed',
    'Cancelled',
  ];

  /// Status for each entry in [filters]; null means "All".
  static const _filterStatuses = <AppointmentStatus?>[
    null,
    AppointmentStatus.scheduled,
    AppointmentStatus.confirmed,
    AppointmentStatus.inProgress,
    AppointmentStatus.completed,
    AppointmentStatus.cancelled,
  ];

  List<AppointmentModel> get filteredAppointments => filterAppointments(
    appointments,
    status: _filterStatuses[selectedFilter],
    query: searchQuery,
  );

  int get scheduledCount =>
      countByStatus(appointments, AppointmentStatus.scheduled);

  int get inProgressCount =>
      countByStatus(appointments, AppointmentStatus.inProgress);

  int get completedCount =>
      countByStatus(appointments, AppointmentStatus.completed);

  @override
  Widget build(BuildContext context) {
    final visibleAppointments = filteredAppointments;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      drawer: AppDrawerHandler(),
      appBar: const BrandedAppBar(title: "Appointments"),
      body: Column(
        children: [
          SearchHeader(
            hint: "Search appointments...",
            onChanged: (value) => setState(() => searchQuery = value),
          ),
          AppointmentStatsRow(
            total: appointments.length,
            scheduled: scheduledCount,
            inProgress: inProgressCount,
            completed: completedCount,
          ),
          AppointmentFilterChips(
            filters: filters,
            selectedIndex: selectedFilter,
            onSelected: (index) => setState(() => selectedFilter = index),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.2),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.filter_list,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "Filter",
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child:
                visibleAppointments.isEmpty
                    ? const EmptyState(
                      icon: Icons.event_busy_outlined,
                      title: "No appointments found",
                    )
                    : LiveRefresh(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        itemCount: visibleAppointments.length,
                        itemBuilder: (context, index) {
                          final appointment = visibleAppointments[index];
                          return AppointmentCard(
                            appointment: appointment,
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                ),
                                builder:
                                    (_) => AppointmentModalSheet(
                                      appointment: appointment,
                                    ),
                              );
                            },
                          );
                        },
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}
