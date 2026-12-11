import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

import 'package:dentist_hospital_system/widgets/settings/settings_widgets.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

class PatientSettingsScreen extends StatefulWidget {
  const PatientSettingsScreen({super.key});

  @override
  State<PatientSettingsScreen> createState() => _PatientSettingsScreenState();
}

class _PatientSettingsScreenState extends State<PatientSettingsScreen> {
  bool appointmentReminder = true;
  bool prescriptionReminder = true;
  bool pushNotifications = true;
  bool emailNotifications = false;
  bool twoFA = false;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: const BrandedAppBar(title: "Settings"),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SettingsBanner(
            icon: Icons.person,
            title: "Patient Account",
            subtitle: "Manage your account preferences",
          ),

          const SizedBox(height: 20),

          const SettingsSectionTitle("Account"),

          const SizedBox(height: 10),

          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.person_outline,
                color: AppColors.primary,
                title: "Edit Profile",
                subtitle: "Update your information",
              ),

              SettingsTile(
                icon: Icons.lock_outline,
                color: Colors.blue,
                title: "Change Password",
                subtitle: "Update account password",
              ),
            ],
          ),

          const SizedBox(height: 20),

          const SettingsSectionTitle("Notifications"),

          const SizedBox(height: 10),

          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.calendar_month_outlined,
                color: AppColors.primary,
                title: "Appointment Reminders",
                subtitle: "Receive appointment alerts",
                value: appointmentReminder,
                onChanged: (v) {
                  setState(() {
                    appointmentReminder = v;
                  });
                },
              ),

              SettingsSwitchTile(
                icon: Icons.receipt_long_outlined,
                color: Colors.green,
                title: "Prescription Updates",
                subtitle: "Receive medication updates",
                value: prescriptionReminder,
                onChanged: (v) {
                  setState(() {
                    prescriptionReminder = v;
                  });
                },
              ),

              SettingsSwitchTile(
                icon: Icons.notifications_outlined,
                color: Colors.orange,
                title: "Push Notifications",
                subtitle: "Enable app notifications",
                value: pushNotifications,
                onChanged: (v) {
                  setState(() {
                    pushNotifications = v;
                  });
                },
              ),

              SettingsSwitchTile(
                icon: Icons.email_outlined,
                color: Colors.blue,
                title: "Email Notifications",
                subtitle: "Receive emails",
                value: emailNotifications,
                onChanged: (v) {
                  setState(() {
                    emailNotifications = v;
                  });
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          const SettingsSectionTitle("Privacy & Security"),

          const SizedBox(height: 10),

          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.security_outlined,
                color: Colors.indigo,
                title: "Two-Factor Authentication",
                subtitle: "Extra account protection",
                value: twoFA,
                onChanged: (v) {
                  setState(() {
                    twoFA = v;
                  });
                },
              ),

              SettingsTile(
                icon: Icons.history_outlined,
                color: Colors.teal,
                title: "Login Activity",
                subtitle: "View login history",
              ),
            ],
          ),

          const SizedBox(height: 20),

          const SettingsSectionTitle("Medical Preferences"),

          const SizedBox(height: 10),

          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.contact_phone_outlined,
                color: Colors.green,
                title: "Emergency Contact",
                subtitle: "Manage emergency contacts",
              ),

              SettingsTile(
                icon: Icons.share_outlined,
                color: Colors.purple,
                title: "Medical Data Sharing",
                subtitle: "Consent preferences",
              ),
            ],
          ),

          const SizedBox(height: 20),

          const SettingsSectionTitle("App Preferences"),

          const SizedBox(height: 10),

          SettingsCard(
            children: [
              SettingsSwitchTile(
                icon: Icons.dark_mode_outlined,
                color: Colors.blueGrey,
                title: "Dark Mode",
                subtitle: "Switch theme",
                value: darkMode,
                onChanged: (v) {
                  setState(() {
                    darkMode = v;
                  });
                },
              ),

              SettingsTile(
                icon: Icons.language_outlined,
                color: Colors.blue,
                title: "Language",
                subtitle: "English",
              ),
            ],
          ),

          const SizedBox(height: 20),

          const SettingsSectionTitle("About"),

          const SizedBox(height: 10),

          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.info_outline,
                color: Colors.grey,
                title: "App Version",
                subtitle: "v1.0.0",
                trailing: const SizedBox(),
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

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
