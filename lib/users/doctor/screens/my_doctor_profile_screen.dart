import 'package:dentist_hospital_system/auth/main_auth/login_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:flutter/material.dart';

class MyDoctorProfileScreen extends StatelessWidget {
  const MyDoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        elevation: 5,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
        iconTheme: IconThemeData(size: 28),
        title: Row(
          children: [
            Image.asset(
              "images/hospital.png",
              scale: 12,
              color: Color(0xff931A23),
            ),
            SizedBox(width: 10),
            Text("My Profile", style: TextStyle(color: Color(0xff931A23))),
          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Profile Header
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Color(0xff931A23),
                  child: Text(
                    "AH",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 14),
                Text(
                  doctors[0].name.toString(),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  doctors[0].specialization.toString(),
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.circle, size: 8, color: Colors.green),
                          SizedBox(width: 4),
                          Text(
                            doctors[0].state.toString(),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(0xff931A23).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        doctors[0].license.toString(),
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xff931A23),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16),

          // Stats
          Row(
            children: [
              _stat(
                "Patients",
                doctors[0].numOfPatients.toString(),
                Icons.people_outline,
              ),
              SizedBox(width: 10),
              _stat(
                "Appointments",
                doctors[0].numOfAppointments.toString(),
                Icons.calendar_today_outlined,
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              _stat(
                "Students",
                doctors[0].numOfStudents.toString(),
                Icons.school_outlined,
              ),
              SizedBox(width: 10),
              _stat(
                "Experience",
                doctors[0].experience.toString(),
                Icons.workspace_premium_outlined,
              ),
            ],
          ),
          SizedBox(height: 20),

          // Contact Information
          _sectionCard("Contact Information", [
            _infoRow(
              Icons.email_outlined,
              "Email",
              doctors[0].email.toString(),
            ),
            _infoRow(
              Icons.phone_outlined,
              "Phone",
              doctors[0].phone.toString(),
            ),
            _infoRow(
              Icons.location_on_outlined,
              "Office",
              "Building A, Room 205",
            ),
          ]),
          SizedBox(height: 16),

          // Professional Info
          _sectionCard("Professional Info", [
            _infoRow(
              Icons.school_outlined,
              "Degree",
              "PhD in ${doctors[0].specialization}",
            ),
            _infoRow(
              Icons.badge_outlined,
              "Staff ID",
              doctors[0].license.toString(),
            ),
            _infoRow(Icons.calendar_today_outlined, "Joined", "March 10, 2018"),
            _infoRow(
              Icons.access_time_outlined,
              "Clinic Hours",
              "Sun-Thu, 9AM-3PM",
            ),
          ]),
          SizedBox(height: 16),

          // Today's Schedule
          _sectionCard("Today's Schedule", [
            _scheduleItem(
              "09:00 AM",
              "Mahmoud Taha",
              "Orthodontic Checkup",
              Colors.blue,
            ),
            Divider(height: 20, color: Colors.grey[200]),
            _scheduleItem(
              "10:30 AM",
              "Sara Ahmed",
              "Root Canal",
              Colors.orange,
            ),
            Divider(height: 20, color: Colors.grey[200]),
            _scheduleItem(
              "01:00 PM",
              "Youssef Khaled",
              "Crown Fitting",
              Color(0xff931A23),
            ),
          ]),
          SizedBox(height: 16),

          // Quick Actions
          _sectionCard("Quick Actions", [
            _actionRow(
              Icons.edit_outlined,
              "Edit Profile",
              Color(0xff931A23),
              () {},
            ),
            Divider(height: 1, color: Colors.grey[200]),
            _actionRow(
              Icons.lock_outlined,
              "Change Password",
              Colors.blue,
              () {},
            ),
            Divider(height: 1, color: Colors.grey[200]),
            _actionRow(
              Icons.schedule_outlined,
              "Manage Schedule",
              Colors.teal,
              () {},
            ),
          ]),
          SizedBox(height: 16),

          // Logout
          GestureDetector(
            onTap:
                () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                  (r) => false,
                ),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, color: Colors.red, size: 22),
                  SizedBox(width: 8),
                  Text(
                    "Sign Out",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _stat(String title, String value, IconData icon) => Expanded(
    child: Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.12),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Color(0xff931A23)),
              SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
  );

  Widget _sectionCard(String title, List<Widget> children) => Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withValues(alpha: 0.12),
          blurRadius: 5,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 14),
        ...children,
      ],
    ),
  );

  Widget _infoRow(IconData icon, String label, String value) => Padding(
    padding: EdgeInsets.only(bottom: 14),
    child: Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xff931A23).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: Color(0xff931A23)),
        ),
        SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
            SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _scheduleItem(
    String time,
    String patient,
    String procedure,
    Color color,
  ) => Row(
    children: [
      Container(
        width: 4,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      SizedBox(width: 12),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          Text(
            patient,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          Text(
            procedure,
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
        ],
      ),
    ],
  );

  Widget _actionRow(
    IconData icon,
    String text,
    Color color,
    VoidCallback onTap,
  ) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey[400]),
        ],
      ),
    ),
  );
}
