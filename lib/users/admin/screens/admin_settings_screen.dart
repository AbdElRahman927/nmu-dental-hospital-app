import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/settings/settings_widgets.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});
  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  bool autoBackup = true;
  bool emailNotif = true;
  bool pushNotif = true;
  bool maintenance = false;
  bool twoFA = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: const BrandedAppBar(title: "Settings"),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          const SettingsBanner(
            icon: Icons.admin_panel_settings,
            title: "System Administrator",
            subtitle: "Full access to all settings",
          ),
          SizedBox(height: 20),
          SettingsSectionTitle("Hospital Management"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.local_hospital_outlined,
                color: AppColors.primary,
                title: "Hospital Information",
                subtitle: "Name, address, contacts",
              ),
              SettingsTile(
                icon: Icons.schedule_outlined,
                color: Colors.blue,
                title: "Working Hours",
                subtitle: "Clinic operating hours",
              ),
              SettingsTile(
                icon: Icons.category_outlined,
                color: Colors.purple,
                title: "Departments",
                subtitle: "Manage departments",
              ),
            ],
          ),
          SizedBox(height: 20),
          SettingsSectionTitle("User Management"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.people_outline,
                color: AppColors.primary,
                title: "Manage Users",
                subtitle: "Doctors, students, staff",
              ),
              SettingsTile(
                icon: Icons.verified_user_outlined,
                color: Colors.green,
                title: "Roles & Permissions",
                subtitle: "Configure access levels",
              ),
              SettingsTile(
                icon: Icons.person_add_outlined,
                color: Colors.orange,
                title: "Pending Approvals",
                subtitle: "3 pending registrations",
                trailing: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "3",
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          SettingsSectionTitle("Security"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.security_outlined,
                color: Colors.blue,
                title: "Two-Factor Auth",
                subtitle: "Require 2FA for all staff",
                value: twoFA,
                onChanged: (v) => setState(() => twoFA = v),
              ),
              SettingsTile(
                icon: Icons.lock_outline,
                color: Colors.teal,
                title: "Password Policy",
                subtitle: "Requirements & expiry",
              ),
              SettingsTile(
                icon: Icons.history_outlined,
                color: Colors.indigo,
                title: "Activity Log",
                subtitle: "View audit trail",
              ),
            ],
          ),
          SizedBox(height: 20),
          SettingsSectionTitle("System"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.backup_outlined,
                color: Colors.green,
                title: "Auto Backup",
                subtitle: "Daily at 3:00 AM",
                value: autoBackup,
                onChanged: (v) => setState(() => autoBackup = v),
              ),
              SettingsSwitchTile(
                icon: Icons.engineering_outlined,
                color: Colors.orange,
                title: "Maintenance Mode",
                subtitle: "Disable access temporarily",
                value: maintenance,
                onChanged: (v) => setState(() => maintenance = v),
              ),
              SettingsSwitchTile(
                icon: Icons.dark_mode_outlined,
                color: Colors.blueGrey,
                title: "Dark Mode",
                subtitle: "Switch to dark theme",
                value: darkMode,
                onChanged: (v) => setState(() => darkMode = v),
              ),
            ],
          ),
          SizedBox(height: 20),
          SettingsSectionTitle("Notifications"),
          SizedBox(height: 10),
          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.email_outlined,
                color: Colors.blue,
                title: "Email Notifications",
                subtitle: "System alerts via email",
                value: emailNotif,
                onChanged: (v) => setState(() => emailNotif = v),
              ),
              SettingsSwitchTile(
                icon: Icons.notifications_outlined,
                color: AppColors.primary,
                title: "Push Notifications",
                subtitle: "In-app notifications",
                value: pushNotif,
                onChanged: (v) => setState(() => pushNotif = v),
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
                subtitle: "v1.0.0 (Build 2026.05)",
                trailing: SizedBox.shrink(),
              ),
              SettingsTile(
                icon: Icons.description_outlined,
                color: Colors.grey,
                title: "Terms & Conditions",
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
