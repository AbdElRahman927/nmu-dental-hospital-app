import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/settings/settings_widgets.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class DoctorSettingsScreen extends StatefulWidget {
  const DoctorSettingsScreen({super.key});
  @override
  State<DoctorSettingsScreen> createState() => _DoctorSettingsScreenState();
}

class _DoctorSettingsScreenState extends State<DoctorSettingsScreen> {
  bool apptReminders = true;
  bool patientAlerts = true;
  bool pushNotif = true;
  bool emailNotif = false;
  bool darkMode = false;
  bool autoAccept = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: const BrandedAppBar(title: "Settings"),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SettingsBanner(
            icon: Icons.medical_services_outlined,
            title: doctors[0].name!,
            subtitle: doctors[0].specialization!,
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("Appointment Settings"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.timer_outlined,
                color: Colors.blue,
                title: "Appointment Duration",
                subtitle: "Default: 30 minutes",
              ),
              SettingsSwitchTile(
                icon: Icons.event_available_outlined,
                color: Colors.green,
                title: "Auto-Accept Appointments",
                subtitle: "New bookings auto-confirmed",
                value: autoAccept,
                onChanged: (v) => setState(() => autoAccept = v),
              ),
              SettingsTile(
                icon: Icons.block_outlined,
                color: Colors.red,
                title: "Blocked Time Slots",
                subtitle: "Manage unavailable times",
              ),
              SettingsTile(
                icon: Icons.repeat_outlined,
                color: Colors.teal,
                title: "Recurring Schedule",
                subtitle: "Set weekly availability",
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
                color: AppColors.primary,
                title: "Appointment Reminders",
                subtitle: "15 min before each appointment",
                value: apptReminders,
                onChanged: (v) => setState(() => apptReminders = v),
              ),
              SettingsSwitchTile(
                icon: Icons.person_outline,
                color: Colors.orange,
                title: "Patient Alerts",
                subtitle: "New bookings & cancellations",
                value: patientAlerts,
                onChanged: (v) => setState(() => patientAlerts = v),
              ),
              SettingsSwitchTile(
                icon: Icons.notifications_outlined,
                color: Colors.blue,
                title: "Push Notifications",
                subtitle: "In-app alerts",
                value: pushNotif,
                onChanged: (v) => setState(() => pushNotif = v),
              ),
              SettingsSwitchTile(
                icon: Icons.email_outlined,
                color: Colors.purple,
                title: "Email Notifications",
                subtitle: "Daily schedule summary",
                value: emailNotif,
                onChanged: (v) => setState(() => emailNotif = v),
              ),
            ],
          ),
          SizedBox(height: 20),

          SettingsSectionTitle("Clinical"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.note_alt_outlined,
                color: AppColors.primary,
                title: "Note Templates",
                subtitle: "Manage clinical note templates",
              ),
              SettingsTile(
                icon: Icons.folder_outlined,
                color: Colors.indigo,
                title: "Patient File Preferences",
                subtitle: "Default view & sorting",
              ),
              SettingsTile(
                icon: Icons.school_outlined,
                color: Colors.orange,
                title: "Student Supervision",
                subtitle: "Evaluation preferences",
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
