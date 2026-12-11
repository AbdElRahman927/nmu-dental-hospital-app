import 'package:dentist_hospital_system/widgets/common/table_cards/table_detail_card.dart';
import 'package:dentist_hospital_system/widgets/common/table_cards/card_model.dart';
import 'package:dentist_hospital_system/screens/appointments/appointments_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/screens/patients/patient_screen.dart';
import 'package:flutter/material.dart';

class StudentTable extends StatelessWidget {
  const StudentTable({super.key});

  @override
  Widget build(BuildContext context) {
    List<CardModel> list = [
      CardModel(
        image: "images/patient.png",
        title: "Total Patients",
        number: students[0].numOfPatients.toString(),
        ontap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PatientsScreen()),
          );
        },
      ),
      CardModel(
        image: "images/calendar.png",
        title: "Appointments",
        number: students[0].numOfAppointments.toString(),
        ontap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AppointmentsScreen(),
            ),
          );
        },
      ),
      CardModel(
        image: "images/diagnosis.png",
        title: "Total Diagnoses",
        number: students[0].numOfAppointments.toString(),
        ontap: null,
      ),
    ];

    return Wrap(
      direction: Axis.horizontal,
      spacing: 20,
      runSpacing: 20,
      children:
          list
              .map(
                (e) => TableDetailsCard(
                  image: Image(
                    image: AssetImage(e.image),
                    color: Color(0xff931A23),
                  ),
                  title: e.title,
                  number: e.number,
                  ontap: e.ontap,
                ),
              )
              .toList(),
    );
  }
}
