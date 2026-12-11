import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:dentist_hospital_system/widgets/common/welcome_banner.dart';
import 'package:dentist_hospital_system/widgets/dashboard/recent_appointments.dart';
import 'package:dentist_hospital_system/widgets/dashboard/student/student_table.dart';
import 'package:dentist_hospital_system/auth/main_auth/drawer_handler.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/widgets/dashboard/notification_bell.dart';
import 'package:dentist_hospital_system/users/student/screens/student_notifications_screen.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/common/progress_item.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';
import 'package:dentist_hospital_system/widgets/dashboard/ai_chat_button.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_section_card.dart';
import 'package:dentist_hospital_system/widgets/dashboard/schedule_item.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AiChatButton(
        role: UserRole.student,
        userName: shortName(students[0].name!),
      ),
      backgroundColor: Colors.grey[200],
      appBar: BrandedAppBar(
        title: "NMU Dental",
        iconSize: 30,
        actions: [
          NotificationBell(
            notifications: studentNotifications,
            destination: (_) => const StudentNotificationsScreen(),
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
              WelcomeBanner(
                userName: students[0].name!,
                bannerstatavalue: [
                  '$studentCasesDone',
                  '${students[0].performance}%',
                  '156h',
                ],
                bannerstatelabel: ['Cases', 'Performance', 'Hours'],
                userrole: UserRole.student,
              ),
              SizedBox(height: 20),

              // Quick overview
              Text(
                "Your Overview",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),

              StudentTable(),

              SizedBox(height: 20),

              // Today's Clinical Sessions
              DashboardSectionCard(
                title: "Today's Schedule",
                badge: todayLabel,
                children: [
                  for (final s in studentTodaySchedule)
                    ScheduleItem(
                      time: s.time,
                      title: s.title,
                      subtitle: s.subtitle,
                      color: s.color,
                    ),
                ],
              ),

              SizedBox(height: 20),

              // Clinical Progress
              DashboardSectionCard(
                title: "Clinical Requirements Progress",
                children: [
                  for (final r in studentRequirements)
                    ProgressItem(
                      label: r.label,
                      done: r.done,
                      total: r.total,
                      color: r.color,
                    ),
                ],
              ),

              SizedBox(height: 20),

              // Supervising Doctor
              DashboardSectionCard(
                title: "Supervising Doctor",
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          doctors[0].initials.toString(),
                          style: TextStyle(
                            color: Colors.white,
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
                              students[0].supervisor.toString(),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              doctors[0].specialization.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.circle, size: 8, color: Colors.green),
                            SizedBox(width: 4),
                            Text(
                              "Available",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20),
              RecentAppointments(),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
