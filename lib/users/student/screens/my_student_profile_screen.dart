import 'package:dentist_hospital_system/widgets/common/sign_out_button.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/profile/profile_widgets.dart';
import 'package:dentist_hospital_system/widgets/common/progress_item.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class MyStudentProfileScreen extends StatelessWidget {
  const MyStudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: const BrandedAppBar(title: "My Profile"),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ProfileHeaderCard(
            initials: students[0].initials.toString(),
            name: students[0].name.toString(),
            subtitle: students[0].email.toString(),
            badges: [
              ProfileBadge(
                text: students[0].year.toString(),
                color: Colors.blue,
              ),
              ProfileBadge(
                text: students[0].id.toString(),
                color: AppColors.primary,
              ),
            ],
          ),
          SizedBox(height: 16),

          // Stats
          Row(
            children: [
              ProfileStatCard(
                title: "Cases Done",
                value: "$studentCasesDone",
                icon: Icons.assignment_turned_in_outlined,
              ),
              SizedBox(width: 10),
              ProfileStatCard(
                title: "Patients",
                value: "${students[0].numOfPatients}",
                icon: Icons.people_outline,
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              ProfileStatCard(
                title: "Attendance",
                value: "92%",
                icon: Icons.check_circle_outline,
              ),
              SizedBox(width: 10),
              ProfileStatCard(
                title: "GPA",
                value: "3.7",
                icon: Icons.star_outline,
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
                value: students[0].email.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.phone_outlined,
                label: "Phone",
                value: students[0].phone.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.badge_outlined,
                label: "Student ID",
                value: students[0].id.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.calendar_today_outlined,
                label: "Enrolled",
                value: "September 2023",
              ),
            ],
          ),
          SizedBox(height: 16),

          // Academic Info
          ProfileSectionCard(
            title: "Academic Info",
            children: [
              ProfileInfoRow(
                icon: Icons.school_outlined,
                label: "Program",
                value: "Bachelor of Dental Surgery",
              ),
              ProfileInfoRow(
                icon: Icons.class_outlined,
                label: "Year",
                value: students[0].year.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.person_outline,
                label: "Supervisor",
                value: students[0].supervisor.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.category_outlined,
                label: "Department",
                value: "Orthodontics",
              ),
            ],
          ),
          SizedBox(height: 16),

          // Clinical Progress
          ProfileSectionCard(
            title: "Clinical Progress",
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
                text: "Download Transcript",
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
