import 'package:dentist_hospital_system/users/admin/screens/admin_notifications_screen.dart';
import 'package:dentist_hospital_system/widgets/common/welcome_banner.dart';
import 'package:dentist_hospital_system/widgets/dashboard/admin/active_doctors.dart';
import 'package:dentist_hospital_system/widgets/dashboard/doctor/active_students.dart';
import 'package:dentist_hospital_system/widgets/dashboard/recent_appointments.dart';
import 'package:dentist_hospital_system/widgets/dashboard/admin/admin_table.dart';
import 'package:dentist_hospital_system/auth/main_auth/drawer_handler.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';
import 'package:dentist_hospital_system/widgets/dashboard/notification_bell.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';
import 'package:dentist_hospital_system/widgets/dashboard/ai_chat_button.dart';
import 'package:dentist_hospital_system/widgets/dashboard/dashboard_section_card.dart';
import 'package:dentist_hospital_system/widgets/dashboard/schedule_item.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AiChatButton(
        role: UserRole.admin,
        userName: shortName(adminName),
      ),
      backgroundColor: Colors.grey[200],
      appBar: BrandedAppBar(
        title: "NMU Dental",
        iconSize: 30,
        actions: [
          NotificationBell(
            notifications: adminNotifications,
            destination: (_) => const AdminNotificationsScreen(),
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
                userrole: UserRole.admin,
                userName: adminName,
                bannerstatavalue: [
                  '${appointments.where((a) => a.date == todayDate).length}',
                  "3",
                  "98%",
                ],
                bannerstatelabel: [
                  "Today's\nAppointments",
                  "Pending\nApprovals",
                  "System\nUptime",
                ],
              ),

              SizedBox(height: 20),

              // Quick overview label
              Text(
                "Hospital Overview",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),

              AdminTable(),

              SizedBox(height: 20),

              // Today's Schedule summary
              DashboardSectionCard(
                title: "Today's Schedule",
                badge: todayLabel,
                children: [
                  ScheduleItem(
                    time: "08:00 AM",
                    title: "Staff Meeting",
                    subtitle: "Conference Room A",
                    color: Colors.blue,
                  ),
                  ScheduleItem(
                    time: "10:00 AM",
                    title: "Equipment Inspection",
                    subtitle: "Radiology Dept.",
                    color: Colors.orange,
                  ),
                  ScheduleItem(
                    time: "01:00 PM",
                    title: "New Doctor Onboarding",
                    subtitle: "Admin Office",
                    color: Colors.green,
                  ),
                ],
              ),

              SizedBox(height: 20),
              ActiveDoctors(),
              SizedBox(height: 20),
              ActiveStudents(),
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
