import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';

/// Demo accounts used until the app is connected to the real backend.
/// Every account shares the same password.
const String demoPassword = '12345678';

const Map<String, UserRole> demoAccounts = {
  'admin@gmail.com': UserRole.admin,
  'doctor@gmail.com': UserRole.doctor,
  'student@gmail.com': UserRole.student,
  'patient@gmail.com': UserRole.patient,
};

/// Returns the role for a valid demo login, or null when the
/// email or password is wrong.
UserRole? roleForCredentials(String email, String password) {
  if (password != demoPassword) return null;
  return demoAccounts[email.trim().toLowerCase()];
}
