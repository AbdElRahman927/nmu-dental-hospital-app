import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/settings/settings_widgets.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class StudentSettingsScreen extends StatefulWidget {
  const StudentSettingsScreen({super.key});
  @override
  State<StudentSettingsScreen> createState() => _StudentSettingsScreenState();
}

class _StudentSettingsScreenState extends State<StudentSettingsScreen> {
  bool classReminders = true;
  bool clinicAlerts = true;
  bool pushNotif = true;
  bool emailNotif = false;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: const BrandedAppBar(title: "Settings"),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SettingsBanner(
            icon: Icons.school_outlined,
            title: students[0].name!,
            subtitle: "${students[0].year} • ${students[0].id}",
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("Academic"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.event_note_outlined,
                color: Colors.blue,
                title: "Class Schedule",
                subtitle: "View & sync schedule",
              ),
              SettingsTile(
                icon: Icons.assignment_outlined,
                color: AppColors.primary,
                title: "Case Log Preferences",
                subtitle: "Default templates",
              ),
              SettingsTile(
                icon: Icons.grading_outlined,
                color: Colors.purple,
                title: "Grade Notifications",
                subtitle: "Exam & evaluation alerts",
              ),
            ],
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("Clinical"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.medical_services_outlined,
                color: AppColors.primary,
                title: "Clinic Preferences",
                subtitle: "Default clinic settings",
              ),
              SettingsTile(
                icon: Icons.person_outline,
                color: Colors.teal,
                title: "Patient Notes Format",
                subtitle: "Template preferences",
              ),
            ],
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("Notifications"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.alarm_outlined,
                color: Colors.blue,
                title: "Class Reminders",
                subtitle: "15 min before sessions",
                value: classReminders,
                onChanged: (v) => setState(() => classReminders = v),
              ),
              SettingsSwitchTile(
                icon: Icons.local_hospital_outlined,
                color: Colors.orange,
                title: "Clinic Alerts",
                subtitle: "Session & patient updates",
                value: clinicAlerts,
                onChanged: (v) => setState(() => clinicAlerts = v),
              ),
              SettingsSwitchTile(
                icon: Icons.notifications_outlined,
                color: AppColors.primary,
                title: "Push Notifications",
                subtitle: "In-app alerts",
                value: pushNotif,
                onChanged: (v) => setState(() => pushNotif = v),
              ),
              SettingsSwitchTile(
                icon: Icons.email_outlined,
                color: Colors.purple,
                title: "Email Notifications",
                subtitle: "Weekly summary",
                value: emailNotif,
                onChanged: (v) => setState(() => emailNotif = v),
              ),
            ],
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("Account"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.lock_outline,
                color: Colors.blue,
                title: "Change Password",
              ),
              SettingsSwitchTile(
                icon: Icons.dark_mode_outlined,
                color: Colors.blueGrey,
                title: "Dark Mode",
                subtitle: "Switch to dark theme",
                value: darkMode,
                onChanged: (v) => setState(() => darkMode = v),
              ),
              SettingsTile(
                icon: Icons.language_outlined,
                color: Colors.teal,
                title: "Language",
                subtitle: "English",
              ),
            ],
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("About"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.info_outline,
                color: Colors.grey,
                title: "App Version",
                subtitle: "v1.0.0",
                trailing: SizedBox.shrink(),
              ),
              SettingsTile(
                icon: Icons.help_outline,
                color: Colors.grey,
                title: "Help & Support",
              ),
              SettingsTile(
                icon: Icons.privacy_tip_outlined,
                color: Colors.grey,
                title: "Privacy Policy",
              ),
            ],
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
