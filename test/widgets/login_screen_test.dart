import 'package:dentist_hospital_system/auth/main_auth/login_screen.dart';
import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/patient_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpLogin(WidgetTester tester) async {
    // Phone-sized screen, like the app is designed for.
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
  }

  Future<void> logIn(WidgetTester tester, String email, String password) async {
    await tester.enterText(find.byType(TextField).at(0), email);
    await tester.enterText(find.byType(TextField).at(1), password);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump(); // start loading
    await tester.pump(const Duration(milliseconds: 600)); // simulated delay
  }

  testWidgets('shows an error when fields are empty', (tester) async {
    await pumpLogin(tester);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Please enter email and password'), findsOneWidget);
  });

  testWidgets('wrong credentials show an error instead of crashing', (
    tester,
  ) async {
    await pumpLogin(tester);

    await logIn(tester, 'admin@gmail.com', 'not-the-password');

    expect(tester.takeException(), isNull);
    expect(find.text('Wrong email or password'), findsOneWidget);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(await SessionManager.isLoggedIn(), isFalse);
  });

  testWidgets('a valid patient login saves the session and opens home', (
    tester,
  ) async {
    await pumpLogin(tester);

    await logIn(tester, 'patient@gmail.com', '12345678');
    await tester.pumpAndSettle();

    expect(find.byType(PatientHomeScreen), findsOneWidget);
    expect(await SessionManager.getUserRole(), UserRole.patient);
  });
}
