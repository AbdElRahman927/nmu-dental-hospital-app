import 'package:dentist_hospital_system/users/patient/screens/patient_appointments/widgets/patient_appointment_card.dart';
import 'package:dentist_hospital_system/widgets/common/empty_state.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_appointments/widgets/patient_appointments_filter_tabs.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_appointments/widgets/patient_appointments_header.dart';
import 'package:dentist_hospital_system/widgets/common/app_search_field.dart';
import 'package:dentist_hospital_system/screens/appointments/model/appointment_model.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class PatientAppointmentsScreen extends StatefulWidget {
  const PatientAppointmentsScreen({super.key});

  @override
  State<PatientAppointmentsScreen> createState() =>
      _PatientAppointmentsScreenState();
}

class _PatientAppointmentsScreenState extends State<PatientAppointmentsScreen> {
  int selectedFilter = 0;
  String search = '';

  // Each entry (except "All") must match AppointmentStatus.label.
  final filters = [
    "All",
    "Scheduled",
    "Confirmed",
    "In Progress",
    "Completed",
    "Cancelled",
  ];

  List<AppointmentModel> get filteredAppointments {
    return myappointments.where((appointment) {
      final matchFilter =
          selectedFilter == 0 ||
          appointment.statusLabel == filters[selectedFilter];

      final matchSearch =
          search.isEmpty ||
          (appointment.doctor?.name ?? '').toLowerCase().contains(
            search.toLowerCase(),
          ) ||
          (appointment.doctor?.specialization ?? '').toLowerCase().contains(
            search.toLowerCase(),
          );

      return matchFilter && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredAppointments;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const BrandedAppBar(title: "My Appointments"),

      body: Column(
        children: [
          PatientAppointmentsHeader(total: myappointments.length),

          Padding(
            padding: const EdgeInsets.all(16),
            child: AppSearchField(
              hint: "Search appointments...",
              fillColor: Colors.white,
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
          ),

          PatientAppointmentsFilterTabs(
            filters: filters,
            selectedFilter: selectedFilter,
            onSelected: (index) {
              setState(() {
                selectedFilter = index;
              });
            },
          ),

          Expanded(
            child:
                filtered.isEmpty
                    ? const EmptyState(
                      icon: Icons.calendar_month_outlined,
                      title: "No appointments found",
                    )
                    : LiveRefresh(
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        itemBuilder:
                            (_, index) => PatientAppointmentCard(
                              appointment: filtered[index],
                            ),
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}
