import 'package:dentist_hospital_system/widgets/common/sign_out_button.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:dentist_hospital_system/widgets/dashboard/schedule_item.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/profile/profile_widgets.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

class MyDoctorProfileScreen extends StatelessWidget {
  const MyDoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: const BrandedAppBar(title: "My Profile"),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ProfileHeaderCard(
            initials: doctors[0].initials,
            name: doctors[0].name.toString(),
            subtitle: doctors[0].specialization.toString(),
            badges: [
              ProfileBadge(
                text: doctors[0].state.toString(),
                color: Colors.green,
                showDot: true,
              ),
              ProfileBadge(
                text: doctors[0].license.toString(),
                color: AppColors.primary,
              ),
            ],
          ),
          SizedBox(height: 16),

          // Stats
          Row(
            children: [
              ProfileStatCard(
                title: "Patients",
                value: doctors[0].numOfPatients.toString(),
                icon: Icons.people_outline,
              ),
              SizedBox(width: 10),
              ProfileStatCard(
                title: "Appointments",
                value: doctors[0].numOfAppointments.toString(),
                icon: Icons.calendar_today_outlined,
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              ProfileStatCard(
                title: "Students",
                value: doctors[0].numOfStudents.toString(),
                icon: Icons.school_outlined,
              ),
              SizedBox(width: 10),
              ProfileStatCard(
                title: "Experience",
                value: doctors[0].experience.toString(),
                icon: Icons.workspace_premium_outlined,
              ),
            ],
          ),
          SizedBox(height: 20),

          // Contact Information
          ProfileSectionCard(
            title: "Contact Information",
            children: [
              ProfileInfoRow(
                icon: Icons.email_outlined,
                label: "Email",
                value: doctors[0].email.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.phone_outlined,
                label: "Phone",
                value: doctors[0].phone.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.location_on_outlined,
                label: "Office",
                value: "Building A, Room 205",
              ),
            ],
          ),
          SizedBox(height: 16),

          // Professional Info
          ProfileSectionCard(
            title: "Professional Info",
            children: [
              ProfileInfoRow(
                icon: Icons.school_outlined,
                label: "Degree",
                value: "PhD in ${doctors[0].department}",
              ),
              ProfileInfoRow(
                icon: Icons.badge_outlined,
                label: "License No.",
                value: doctors[0].license.toString(),
              ),
              ProfileInfoRow(
                icon: Icons.calendar_today_outlined,
                label: "Joined",
                value: "March 10, 2018",
              ),
              ProfileInfoRow(
                icon: Icons.access_time_outlined,
                label: "Clinic Hours",
                value: "Sun-Thu, 9AM-3PM",
              ),
            ],
          ),
          SizedBox(height: 16),

          // Today's Schedule
          ProfileSectionCard(
            title: "Today's Schedule",
            children: [
              for (final s in doctorTodaySchedule)
                ScheduleItem(
                  time: s.time,
                  title: s.title,
                  subtitle: s.subtitle,
                  color: s.color,
                  status: s.status,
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
                icon: Icons.schedule_outlined,
                text: "Manage Schedule",
                color: Colors.teal,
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
