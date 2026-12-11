import 'package:dentist_hospital_system/users/admin/screens/admin_notifications_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/my_admin_profile_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/admin_settings_screen.dart';
import 'package:dentist_hospital_system/auth/main_auth/app_session.dart';
import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';
import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/admin_dashboard.dart';
import 'package:dentist_hospital_system/screens/doctors/doctors_screen.dart';
import 'package:dentist_hospital_system/screens/help_support_screen.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:dentist_hospital_system/screens/students/students_screen.dart';
import 'package:dentist_hospital_system/users/admin/drawer/admin_drawer_tile.dart';
import 'package:dentist_hospital_system/auth/main_auth/login_screen.dart';
import 'package:flutter/material.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  Future<void> logout(BuildContext context) async {
    final navigator = Navigator.of(context);
    await SessionManager.logout();

    AppSession.currentRole = null;

    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // Header with user profile
            Container(
              padding: EdgeInsets.fromLTRB(20, 16, 12, 16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xff931A23),
                    child: Text(
                      "A",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ADMIN",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xff931A23).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "Admin",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xff931A23),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, size: 22, color: Colors.grey[500]),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: Colors.grey[200]),

            // Scrollable menu
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                children: [
                  _sectionLabel("MAIN MENU"),
                  AdminDrawerTile(
                    text: "Dashboard",
                    icon: Icon(
                      Icons.dashboard_outlined,
                      color: Color(0xff931A23),
                    ),
                    onTap:
                        () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminDashboard(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Doctors",
                    icon: Image.asset(
                      "images/doctor.png",
                      width: 24,
                      color: Color(0xff931A23),
                    ),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DoctorsScreen(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Students",
                    icon: Image.asset(
                      "images/graduation.png",
                      width: 24,
                      color: Color(0xff931A23),
                    ),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const StudentsScreen(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Patients",
                    icon: Icon(Icons.people_outline, color: Color(0xff931A23)),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PatientsScreen(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Appointments",
                    icon: Icon(
                      Icons.calendar_month_outlined,
                      color: Color(0xff931A23),
                    ),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AppointmentsScreen(),
                          ),
                        ),
                  ),

                  SizedBox(height: 8),
                  Divider(height: 1, color: Colors.grey[200]),
                  SizedBox(height: 8),
                  _sectionLabel("ACCOUNT"),
                  AdminDrawerTile(
                    text: "My Profile",
                    icon: Icon(Icons.person_outline, color: Color(0xff931A23)),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MyAdminProfileScreen(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Notifications",
                    icon: Icon(
                      Icons.notifications_none,
                      color: Color(0xff931A23),
                    ),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminNotificationsScreen(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Settings",
                    icon: Icon(
                      Icons.settings_outlined,
                      color: Color(0xff931A23),
                    ),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminSettingsScreen(),
                          ),
                        ),
                  ),
                  AdminDrawerTile(
                    text: "Help & Support",
                    icon: Icon(Icons.help_outline, color: Color(0xff931A23)),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HelpSupportScreen(),
                          ),
                        ),
                  ),
                ],
              ),
            ),

            // Logout button
            Divider(height: 1, color: Colors.grey[200]),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: InkWell(
                onTap: () => logout(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, size: 20, color: Colors.red[700]),
                      SizedBox(width: 8),
                      Text(
                        "Sign Out",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.red[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
    padding: EdgeInsets.only(left: 12, bottom: 6, top: 4),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: Colors.grey[400],
        letterSpacing: 1.2,
      ),
    ),
  );
}
