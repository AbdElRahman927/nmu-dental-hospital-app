import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('starts logged out with no role', () async {
    expect(await SessionManager.isLoggedIn(), isFalse);
    expect(await SessionManager.getUserRole(), isNull);
  });

  test('saveSession stores the login state and role', () async {
    await SessionManager.saveSession(UserRole.doctor);

    expect(await SessionManager.isLoggedIn(), isTrue);
    expect(await SessionManager.getUserRole(), UserRole.doctor);
  });

  test('logout clears the session', () async {
    await SessionManager.saveSession(UserRole.patient);
    await SessionManager.logout();

    expect(await SessionManager.isLoggedIn(), isFalse);
    expect(await SessionManager.getUserRole(), isNull);
  });

  test('an unknown stored role returns null instead of crashing', () async {
    SharedPreferences.setMockInitialValues({
      'is_logged_in': true,
      'user_role': 'superuser',
    });

    expect(await SessionManager.getUserRole(), isNull);
  });
}
