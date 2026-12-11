import 'package:dentist_hospital_system/widgets/common/sign_out_button.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/profile/profile_widgets.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class MyAdminProfileScreen extends StatelessWidget {
  const MyAdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: const BrandedAppBar(title: "My Profile"),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ProfileHeaderCard(
            initials: adminInitials,
            name: adminName,
            subtitle: "System Administrator",
            badges: [
              ProfileBadge(text: "Active", color: Colors.green, showDot: true),
            ],
          ),
          SizedBox(height: 16),

          // Stats row
          Row(
            children: [
              ProfileStatCard(
                title: "Total Staff",
                value: (doctors.length + students.length).toString(),
                icon: Icons.people_outline,
              ),
              SizedBox(width: 10),
              ProfileStatCard(
                title: "Departments",
                value:
                    doctors.map((d) => d.department).toSet().length.toString(),
                icon: Icons.business_outlined,
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              ProfileStatCard(
                title: "Active Doctors",
                value: doctors.length.toString(),
                icon: Icons.medical_services_outlined,
              ),
              SizedBox(width: 10),
              ProfileStatCard(
                title: "Students",
                value: students.length.toString(),
                icon: Icons.school_outlined,
              ),
            ],
          ),
          SizedBox(height: 20),

          // Personal Information
          ProfileSectionCard(
            title: "Personal Information",
            children: [
              ProfileInfoRow(
                icon: Icons.email_outlined,
                label: "Email",
                value: "admin@nmu.edu.eg",
              ),
              ProfileInfoRow(
                icon: Icons.phone_outlined,
                label: "Phone",
                value: "+20 1012345678",
              ),
              ProfileInfoRow(
                icon: Icons.badge_outlined,
                label: "Employee ID",
                value: "ADM-2020-001",
              ),
              ProfileInfoRow(
                icon: Icons.calendar_today_outlined,
                label: "Joined",
                value: "January 15, 2020",
              ),
            ],
          ),
          SizedBox(height: 16),

          // Quick Actions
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
                icon: Icons.lock_outlined,
                text: "Change Password",
                color: Colors.blue,
                onTap: () {},
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ProfileActionRow(
                icon: Icons.download_outlined,
                text: "Download Data",
                color: Colors.green,
                onTap: () {},
              ),
            ],
          ),
          SizedBox(height: 16),

          const SignOutButton(),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
