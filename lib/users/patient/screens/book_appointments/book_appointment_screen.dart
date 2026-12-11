import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/utils/date_format.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_appointments/screens/patient_appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/demo_session_data.dart';
import 'package:dentist_hospital_system/screens/doctors/model/doctor_model.dart';
import 'package:dentist_hospital_system/screens/appointments/model/appointment_model.dart';
import 'package:intl/intl.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/doctor_card.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/section_header.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/date_selector.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/time_slots_list.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/notes_field.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/booking_button.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  int selectedDoctorIndex = 0;
  // The demo is set on [todayDate], so the first free day is tomorrow.
  DateTime selectedDate = demoToday.add(const Duration(days: 1));
  String selectedTime = "";
  bool isBooking = false;

  Future<void> _book() async {
    if (selectedTime.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a time slot")),
      );
      return;
    }

    setState(() => isBooking = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;

    final doctor = doctors[selectedDoctorIndex];
    final booked = AppointmentModel(
      doctor: DoctorModel(name: doctor.name, specialization: doctor.department),
      date: DateFormat('yyyy-MM-dd').format(selectedDate),
      time: selectedTime,
      location: '${doctor.department} Clinic',
      state: 'Scheduled',
    );
    _addToMyAppointments(booked);
    setState(() => isBooking = false);

    showDialog(
      context: context,
      builder: (context) => _BookedDialog(appointment: booked),
    );
  }

  /// Adds the booking to the patient's list, before the first appointment
  /// that comes after it, so "My Appointments" stays in date order.
  void _addToMyAppointments(AppointmentModel booked) {
    final index = myappointments.indexWhere(
      (a) =>
          a.safeStatus == AppointmentStatus.completed ||
          a.safeStatus == AppointmentStatus.cancelled ||
          (a.date ?? '').compareTo(booked.date!) > 0,
    );
    myappointments.insert(index == -1 ? myappointments.length : index, booked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BrandedAppBar(title: "Book Appointment"),
      backgroundColor: Colors.grey[100],

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            /// Doctor Selection
            const SectionHeader(title: "Select Doctor"),
            SizedBox(
              height: 90,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  return DoctorCard(
                    doctor: doctors[index],
                    isSelected: selectedDoctorIndex == index,
                    onTap: () {
                      setState(() => selectedDoctorIndex = index);
                    },
                  );
                },
              ),
            ),

            /// Date
            const SectionHeader(title: "Select Date"),
            DateSelector(
              firstDate: demoToday.add(const Duration(days: 1)),
              selectedDate: selectedDate,
              onDatePicked: (date) {
                setState(() => selectedDate = date);
              },
            ),

            /// Time
            const SectionHeader(title: "Select Time"),
            TimeSlotsList(
              selectedTime: selectedTime,
              onSelect: (time) {
                setState(() => selectedTime = time);
              },
            ),

            /// Notes
            const SectionHeader(title: "Notes"),
            const NotesField(),

            const SizedBox(height: 20),

            /// Button
            BookingButton(onTap: _book, isLoading: isBooking),
          ],
        ),
      ),
    );
  }
}

/// Confirmation shown once the booking went through.
class _BookedDialog extends StatelessWidget {
  const _BookedDialog({required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      icon: const Icon(
        Icons.check_circle_rounded,
        color: Colors.green,
        size: 56,
      ),
      title: const Text("Appointment Booked"),
      content: Text(
        "${appointment.doctor?.name}\n"
        "${formatDateText(appointment.date)} at ${appointment.time}\n"
        "${appointment.location}",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.grey[700], height: 1.5),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          // Back to the patient home screen.
          onPressed:
              () => Navigator.of(context).popUntil((route) => route.isFirst),
          child: const Text("Done"),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
          onPressed: () {
            final navigator = Navigator.of(context);
            navigator.popUntil((route) => route.isFirst);
            navigator.push(
              MaterialPageRoute(
                builder: (_) => const PatientAppointmentsScreen(),
              ),
            );
          },
          child: const Text("View Appointments"),
        ),
      ],
    );
  }
}
