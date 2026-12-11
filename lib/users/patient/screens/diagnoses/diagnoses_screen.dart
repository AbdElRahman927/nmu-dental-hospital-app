import 'package:dentist_hospital_system/users/patient/screens/diagnoses/model/diagnoses_model.dart';
import 'package:dentist_hospital_system/users/patient/screens/diagnoses/widgets/diagnoses_card.dart';
import 'package:dentist_hospital_system/users/patient/screens/diagnoses/widgets/diagnoses_details_sheet.dart';
import 'package:dentist_hospital_system/widgets/common/empty_state.dart';
import 'package:dentist_hospital_system/users/patient/screens/diagnoses/widgets/diagnoses_header.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/widgets/common/app_search_field.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

class DiagnosesScreen extends StatefulWidget {
  const DiagnosesScreen({super.key});

  @override
  State<DiagnosesScreen> createState() => _DiagnosesScreenState();
}

class _DiagnosesScreenState extends State<DiagnosesScreen> {
  String searchQuery = '';

  final List<DiagnosisModel> diagnoses = [
    DiagnosisModel(
      id: "DX001",
      title: "Orthodontic Assessment",
      doctorName: "Dr. Ahmed Hassan",
      specialization: "Orthodontics",
      date: DateTime(2026, 4, 10),
      chiefComplaint: "Misaligned teeth",
      clinicalFindings: "Crowding in upper jaw",
      diagnosis: "Class II Malocclusion",
      treatmentPlan: "Braces for 18 months",
      recommendations: "Regular oral hygiene",
      followUp: "After 4 weeks",
      status: DiagnosisStatus.active,
    ),
    DiagnosisModel(
      id: "DX002",
      title: "Periodontal Examination",
      doctorName: "Dr. Nadia Farouk",
      specialization: "Periodontics",
      date: DateTime(2026, 3, 15),
      chiefComplaint: "Bleeding gums",
      clinicalFindings: "Inflammation detected",
      diagnosis: "Gingivitis",
      treatmentPlan: "Deep cleaning",
      recommendations: "Use medicated mouthwash",
      followUp: "After 2 weeks",
      status: DiagnosisStatus.resolved,
    ),
  ];

  List<DiagnosisModel> get filtered {
    if (searchQuery.isEmpty) return diagnoses;

    return diagnoses.where((d) {
      return d.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          d.doctorName.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final records = filtered;

    return Scaffold(
      backgroundColor: AppColors.pageBackground,

      appBar: const BrandedAppBar(title: "Diagnoses"),

      body: Column(
        children: [
          DiagnosisHeader(total: diagnoses.length),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AppSearchField(
              hint: "Search diagnoses...",
              fillColor: Colors.white,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child:
                records.isEmpty
                    ? const EmptyState(
                      icon: Icons.medical_information_outlined,
                      title: "No diagnoses found",
                    )
                    : LiveRefresh(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: records.length,
                        itemBuilder: (_, index) {
                          final diagnosis = records[index];

                          return DiagnosisCard(
                            diagnosis: diagnosis,
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (_) {
                                  return DiagnosisDetailsSheet(
                                    diagnosis: diagnosis,
                                  );
                                },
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
