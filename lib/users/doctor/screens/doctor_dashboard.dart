import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:dentist_hospital_system/widgets/common/welcome_banner.dart';
import 'package:dentist_hospital_system/widgets/dashboard/doctor/active_students.dart';
import 'package:dentist_hospital_system/widgets/dashboard/doctor/doctor_table.dart';
import 'package:dentist_hospital_system/widgets/dashboard/recent_appointments.dart';
import 'package:dentist_hospital_system/auth/main_auth/drawer_handler.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/widgets/dashboard/notification_bell.dart';
import 'package:dentist_hospital_system/users/doctor/screens/doctor_notifications_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';
import 'package:dentist_hospital_system/widgets/dashboard/ai_chat_button.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_section_card.dart';
import 'package:dentist_hospital_system/widgets/dashboard/schedule_item.dart';

class DoctorDashboard extends StatefulWidget {
  const DoctorDashboard({super.key});

  @override
  State<DoctorDashboard> createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AiChatButton(
        role: UserRole.doctor,
        userName: shortName(doctors[0].name!),
      ),
      backgroundColor: Colors.grey[200],
      appBar: BrandedAppBar(
        title: "NMU Dental",
        iconSize: 30,
        actions: [
          NotificationBell(
            notifications: doctorNotifications,
            destination: (_) => const DoctorNotificationsScreen(),
          ),
        ],
      ),
      drawer: AppDrawerHandler(),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.grey[200]),
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: LiveRefresh(
          child: ListView(
            children: [
              SizedBox(height: 16),
              // Welcome banner
              WelcomeBanner(
                userName: doctors[0].name!,
                bannerstatavalue: [
                  '${doctorTodaySchedule.length}',
                  '${doctors[0].numOfStudents}',
                  '${doctorPendingCases.length}',
                ],
                bannerstatelabel: [
                  'Today\'s Patients',
                  'Supervised Students',
                  'Pending Reviews',
                ],
                userrole: UserRole.doctor,
              ),
              SizedBox(height: 20),

              // Quick overview
              Text(
                "Your Overview",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),

              DoctorTable(),

              SizedBox(height: 20),

              // Today's Clinic Schedule
              DashboardSectionCard(
                title: "Today's Clinic",
                badge: todayLabel,
                children: [
                  for (final s in doctorTodaySchedule)
                    ScheduleItem(
                      time: s.time,
                      title: s.title,
                      subtitle: s.subtitle,
                      color: s.color,
                      status: s.status,
                    ),
                ],
              ),

              SizedBox(height: 20),

              // Student supervision section
              DashboardSectionCard(
                title: "Pending Student Cases",
                badge: "${doctorPendingCases.length} pending",
                badgeColor: Colors.orange.shade800,
                children: [
                  for (final c in doctorPendingCases)
                    _caseItem(c.student, c.procedure, c.submitted),
                ],
              ),

              SizedBox(height: 20),
              ActiveStudents(supervisor: doctors[0].name),
              SizedBox(height: 20),
              RecentAppointments(),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _caseItem(String student, String procedure, String time) => Padding(
    padding: EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.primary,
          child: Text(
            student.split(' ').map((w) => w[0]).join(),
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                student,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              Text(
                procedure,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        Text(time, style: TextStyle(fontSize: 11, color: Colors.grey[400])),
      ],
    ),
  );
}
