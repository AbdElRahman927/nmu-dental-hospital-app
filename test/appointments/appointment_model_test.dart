import 'package:dentist_hospital_system/screens/appointments/model/appointment_model.dart';
import 'package:dentist_hospital_system/screens/patients/model/patient_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppointmentModel.safeStatus', () {
    final cases = {
      'Scheduled': AppointmentStatus.scheduled,
      'pending': AppointmentStatus.scheduled,
      'InProgress': AppointmentStatus.inProgress,
      'Completed': AppointmentStatus.completed,
      'Confirmed': AppointmentStatus.confirmed,
      'Cancelled': AppointmentStatus.cancelled,
      'canceled': AppointmentStatus.cancelled,
    };

    cases.forEach((raw, expected) {
      test('parses "$raw"', () {
        expect(AppointmentModel(state: raw).safeStatus, expected);
      });
    });

    test('falls back to scheduled for unknown or missing values', () {
      expect(
        AppointmentModel(state: 'something-else').safeStatus,
        AppointmentStatus.scheduled,
      );
      expect(AppointmentModel().safeStatus, AppointmentStatus.scheduled);
    });
  });

  group('AppointmentModel display getters', () {
    test('use placeholders when related data is missing', () {
      final appointment = AppointmentModel();

      expect(appointment.appointmentTitle, 'Appointment');
      expect(appointment.patientName, '-');
      expect(appointment.doctorName, '-');
      expect(appointment.hasStudent, isFalse);
    });

    test('read values from the linked patient', () {
      final appointment = AppointmentModel(
        title: 'Root Canal Treatment',
        patient: PatientModel(name: 'Sara Ali', phone: '0100'),
      );

      expect(appointment.appointmentTitle, 'Root Canal Treatment');
      expect(appointment.patientName, 'Sara Ali');
      expect(appointment.patientPhone, '0100');
      expect(appointment.hasPatient, isTrue);
    });
  });
}
