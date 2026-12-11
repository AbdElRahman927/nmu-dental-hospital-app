import 'package:dentist_hospital_system/screens/doctors/model/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/doctor_card.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/section_header.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/date_selector.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/time_slots_list.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/notes_field.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/widgets/booking_button.dart';

class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  int selectedDoctorIndex = 0;
  DateTime selectedDate = DateTime.now();
  String selectedTime = "";

  final doctors = [
    DoctorModel(name: "Dr. Ahmed", specialization: "Orthodontist", image: ""),
    DoctorModel(name: "Dr. Sara", specialization: "Dentist", image: ""),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Appointment"),
        backgroundColor: Colors.white,
      ),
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
            BookingButton(
              onTap: () {
                if (selectedTime.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please select a time slot")),
                  );
                  return;
                }
                // TODO(backend): send the booking request to the API.
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      backgroundColor: Colors.white,
                      title: const Text("Appointment Booked"),
                      content: const Text(
                        "Your appointment has been booked successfully!",
                      ),
                      actions: [
                        TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xff931A23),
                          ),
                          onPressed: () {
                            // Close the dialog and the booking screen and
                            // return to the patient home screen.
                            Navigator.of(
                              context,
                            ).popUntil((route) => route.isFirst);
                          },
                          child: const Text(
                            "OK",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
