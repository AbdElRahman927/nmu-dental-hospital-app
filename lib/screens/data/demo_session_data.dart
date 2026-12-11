import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Details of the signed-in demo users that are not part of the shared
/// lists in data.dart, kept in one place so every screen tells the same
/// story. The demo users themselves are: doctors[0], students[0] and
/// patients[0] (see data.dart) and the admin below.
///
/// The app is a demo frozen on one day, so "today" is fixed.

/// "Today" for every dashboard, in the formats the screens need.
const String todayDate = '2026-05-08';
const String todayLabel = 'May 8';

/// The signed-in administrator.
const String adminName = 'Mohamed Yasser';
const String adminInitials = 'MY';

/// First name of a full name, used in short greetings
/// ("Dr. Ahmed Hassan" -> "Dr. Ahmed").
String shortName(String fullName) {
  final parts = fullName.split(' ');
  if (parts.first == 'Dr.' && parts.length > 1) return 'Dr. ${parts[1]}';
  return parts.first;
}

/// One row of a day's schedule.
typedef ScheduleEntry =
    ({String time, String title, String subtitle, Color color, String? status});

/// Today's clinic of the demo doctor (Dr. Ahmed Hassan, Orthodontics).
/// The 10:00 AM visit is appointment APT-2026-001 in data.dart.
const List<ScheduleEntry> doctorTodaySchedule = [
  (
    time: '09:00 AM',
    title: 'Omar Khaled',
    subtitle: 'Braces Adjustment',
    color: Colors.green,
    status: 'Completed',
  ),
  (
    time: '10:00 AM',
    title: 'Mahmoud Taha',
    subtitle: 'Orthodontic Follow-up',
    color: AppColors.primary,
    status: 'In Progress',
  ),
  (
    time: '12:00 PM',
    title: 'Ali Mohamed',
    subtitle: 'Retainer Fitting',
    color: Colors.orange,
    status: 'Pending',
  ),
  (
    time: '01:30 PM',
    title: 'Nour Ibrahim',
    subtitle: 'Initial Orthodontic Consultation',
    color: Colors.blue,
    status: 'Confirmed',
  ),
];

/// Today's schedule of the demo student (Ahmed Samir), who assists
/// their supervisor with the 10:00 AM visit above.
const List<ScheduleEntry> studentTodaySchedule = [
  (
    time: '09:00 AM',
    title: 'Clinical Rotation',
    subtitle: 'Orthodontics Dept. - Dr. Ahmed Hassan',
    color: Colors.blue,
    status: null,
  ),
  (
    time: '10:00 AM',
    title: 'Patient: Mahmoud Taha',
    subtitle: 'Orthodontic Follow-up (Supervised)',
    color: AppColors.primary,
    status: null,
  ),
  (
    time: '01:00 PM',
    title: 'Lecture: Dental Materials',
    subtitle: 'Hall B - Prof. Samir',
    color: Colors.orange,
    status: null,
  ),
  (
    time: '03:00 PM',
    title: 'Lab Session',
    subtitle: 'Prosthodontics Lab',
    color: Colors.green,
    status: null,
  ),
];

/// Case reports waiting for the demo doctor's review, from the students
/// they supervise.
const List<({String student, String procedure, String submitted})>
doctorPendingCases = [
  (
    student: 'Ahmed Samir',
    procedure: 'Composite Filling - Tooth #14',
    submitted: 'Submitted 2h ago',
  ),
  (
    student: 'Mariam Adel',
    procedure: 'Scaling & Polishing',
    submitted: 'Submitted yesterday',
  ),
];

/// The demo student's clinical requirements: done out of required.
const List<({String label, int done, int total, Color color})>
studentRequirements = [
  (label: 'Composite Fillings', done: 8, total: 10, color: Colors.blue),
  (label: 'Crown Preparations', done: 6, total: 10, color: Colors.purple),
  (label: 'Root Canals', done: 3, total: 5, color: AppColors.primary),
  (label: 'Extractions', done: 6, total: 8, color: Colors.orange),
  (label: 'Scaling & Polishing', done: 12, total: 15, color: Colors.green),
];

/// Total cases the demo student has completed.
int get studentCasesDone =>
    studentRequirements.fold(0, (sum, r) => sum + r.done);

/// [todayDate] as a date, e.g. for date pickers.
DateTime get demoToday => DateTime.parse(todayDate);
