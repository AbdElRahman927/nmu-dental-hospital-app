import 'package:dentist_hospital_system/auth/main_auth/demo_accounts.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('roleForCredentials', () {
    test('returns the matching role for every demo account', () {
      expect(
        roleForCredentials('admin@gmail.com', demoPassword),
        UserRole.admin,
      );
      expect(
        roleForCredentials('doctor@gmail.com', demoPassword),
        UserRole.doctor,
      );
      expect(
        roleForCredentials('student@gmail.com', demoPassword),
        UserRole.student,
      );
      expect(
        roleForCredentials('patient@gmail.com', demoPassword),
        UserRole.patient,
      );
    });

    test('ignores email case and surrounding spaces', () {
      expect(
        roleForCredentials('  Doctor@Gmail.com ', demoPassword),
        UserRole.doctor,
      );
    });

    test('returns null for a wrong password', () {
      expect(roleForCredentials('admin@gmail.com', 'wrong-password'), isNull);
    });

    test('returns null for an unknown email', () {
      expect(roleForCredentials('nobody@gmail.com', demoPassword), isNull);
    });
  });
}
