import 'package:dentist_hospital_system/screens/appointments/model/appointment_filters.dart';
import 'package:dentist_hospital_system/screens/appointments/model/appointment_model.dart';
import 'package:dentist_hospital_system/screens/doctors/model/doctor_model.dart';
import 'package:dentist_hospital_system/screens/patients/model/patient_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final appointments = [
    AppointmentModel(
      id: 'APT-1',
      title: 'Orthodontic Follow-up',
      state: 'Scheduled',
      patient: PatientModel(name: 'Mahmoud Taha'),
      doctor: DoctorModel(name: 'Dr. Ahmed Hassan'),
    ),
    AppointmentModel(
      id: 'APT-2',
      title: 'Crown Placement',
      state: 'Confirmed',
      patient: PatientModel(name: 'Ahmed Salah'),
      doctor: DoctorModel(name: 'Dr. Sara Mohamed'),
    ),
    AppointmentModel(
      id: 'APT-3',
      title: 'Dental Cleaning',
      state: 'Completed',
      patient: PatientModel(name: 'Fatma Ibrahim'),
      doctor: DoctorModel(name: 'Dr. Mona Rashid'),
    ),
  ];

  List<String?> ids(List<AppointmentModel> list) =>
      list.map((a) => a.id).toList();

  test('no status and no query returns everything', () {
    expect(filterAppointments(appointments), hasLength(3));
  });

  test('filters by status, including confirmed', () {
    expect(
      ids(
        filterAppointments(appointments, status: AppointmentStatus.confirmed),
      ),
      ['APT-2'],
    );
  });

  test('searches title, patient, doctor and id, ignoring case', () {
    expect(ids(filterAppointments(appointments, query: 'crown')), ['APT-2']);
    expect(ids(filterAppointments(appointments, query: 'FATMA')), ['APT-3']);
    expect(ids(filterAppointments(appointments, query: 'hassan')), ['APT-1']);
    expect(ids(filterAppointments(appointments, query: 'apt-3')), ['APT-3']);
  });

  test('combines status and query', () {
    expect(
      filterAppointments(
        appointments,
        status: AppointmentStatus.completed,
        query: 'ahmed',
      ),
      isEmpty,
    );
  });

  test('countByStatus counts each status', () {
    expect(countByStatus(appointments, AppointmentStatus.scheduled), 1);
    expect(countByStatus(appointments, AppointmentStatus.cancelled), 0);
  });
}
