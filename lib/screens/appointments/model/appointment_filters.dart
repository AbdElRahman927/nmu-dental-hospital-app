import 'package:dentist_hospital_system/screens/appointments/model/appointment_model.dart';

/// Returns the appointments that match [status] (null means any status)
/// and whose title, patient, doctor or id contains [query].
List<AppointmentModel> filterAppointments(
  List<AppointmentModel> appointments, {
  AppointmentStatus? status,
  String query = '',
}) {
  final q = query.trim().toLowerCase();

  return appointments.where((appointment) {
    final matchesStatus = status == null || appointment.safeStatus == status;

    final matchesSearch =
        q.isEmpty ||
        appointment.appointmentTitle.toLowerCase().contains(q) ||
        appointment.patientName.toLowerCase().contains(q) ||
        appointment.doctorName.toLowerCase().contains(q) ||
        (appointment.id ?? '').toLowerCase().contains(q);

    return matchesStatus && matchesSearch;
  }).toList();
}

/// Number of appointments with the given [status].
int countByStatus(
  List<AppointmentModel> appointments,
  AppointmentStatus status,
) => appointments.where((a) => a.safeStatus == status).length;
