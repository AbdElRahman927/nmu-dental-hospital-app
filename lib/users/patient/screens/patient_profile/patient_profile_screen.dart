import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/common/sign_out_button.dart';
import 'package:dentist_hospital_system/widgets/profile/profile_widgets.dart';

class PatientProfileScreen extends StatelessWidget {
  const PatientProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: const BrandedAppBar(title: "My Profile"),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ProfileHeaderCard(
            initials: patients[0].initials,
            name: patients[0].name.toString(),
            badges: [
              ProfileBadge(
                text: "Patient ID: ${patients[0].id}",
                color: AppColors.primary,
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              ProfileStatCard(
                title: "Appointments",
                value: "${patients[0].appointments?.length}",
                icon: Icons.calendar_month_outlined,
              ),

              SizedBox(width: 10),

              ProfileStatCard(
                title: "Visits",
                value: "${patients[0].appointments?.length}",
                icon: Icons.medical_services_outlined,
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: const [
              ProfileStatCard(
                title: "Prescriptions",
                value: "3",
                icon: Icons.receipt_long_outlined,
              ),

              SizedBox(width: 10),

              ProfileStatCard(
                title: "Diagnoses",
                value: "2",
                icon: Icons.health_and_safety_outlined,
              ),
            ],
          ),

          const SizedBox(height: 20),

          ProfileSectionCard(
            title: "Personal Information",
            children: [
              ProfileInfoRow(
                icon: Icons.email_outlined,
                label: "Email",
                value: patients[0].email!,
              ),

              ProfileInfoRow(
                icon: Icons.phone_outlined,
                label: "Phone",
                value: patients[0].phone!,
              ),

              ProfileInfoRow(
                icon: Icons.person_outline,
                label: "Gender",
                value: patients[0].gender!,
              ),

              ProfileInfoRow(
                icon: Icons.cake_outlined,
                label: "Date of Birth",
                value: "15 May 2000",
              ),
            ],
          ),

          const SizedBox(height: 16),

          ProfileSectionCard(
            title: "Medical Information",
            children: const [
              ProfileInfoRow(
                icon: Icons.bloodtype_outlined,
                label: "Blood Type",
                value: "A+",
              ),

              ProfileInfoRow(
                icon: Icons.warning_amber_outlined,
                label: "Allergies",
                value: "Penicillin",
              ),

              ProfileInfoRow(
                icon: Icons.favorite_outline,
                label: "Chronic Diseases",
                value: "None",
              ),
            ],
          ),

          const SizedBox(height: 16),

          ProfileSectionCard(
            title: "Quick Actions",
            children: [
              ProfileActionRow(
                icon: Icons.edit_outlined,
                text: "Edit Profile",
                color: AppColors.primary,
                onTap: () {},
              ),

              Divider(height: 1, color: Colors.grey[200]),

              ProfileActionRow(
                icon: Icons.lock_outline,
                text: "Change Password",
                color: Colors.blue,
                onTap: () {},
              ),

              Divider(height: 1, color: Colors.grey[200]),

              ProfileActionRow(
                icon: Icons.download_outlined,
                text: "Download Medical Report",
                color: Colors.green,
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 20),

          const SignOutButton(),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
