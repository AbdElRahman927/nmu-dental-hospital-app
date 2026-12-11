import 'package:dentist_hospital_system/auth/main_auth/login_screen.dart';
import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/screens/notifications/notifications_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/my_admin_profile_screen.dart';
import 'package:dentist_hospital_system/screens/data/data.dart';
import 'package:dentist_hospital_system/users/patient/screens/book_appointments/book_appointment_screen.dart';
import 'package:dentist_hospital_system/widgets/dashboard/notification_bell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  void usePhoneScreen(WidgetTester tester) {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
  }

  testWidgets('Sign Out on a profile screen clears the saved session', (
    tester,
  ) async {
    usePhoneScreen(tester);
    SharedPreferences.setMockInitialValues({});
    await SessionManager.saveSession(UserRole.admin);

    await tester.pumpWidget(const MaterialApp(home: MyAdminProfileScreen()));
    await tester.scrollUntilVisible(find.text('Sign Out'), 300);
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    // Asks first; confirming signs out.
    expect(find.text('Sign out?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(await SessionManager.isLoggedIn(), isFalse);
  });

  testWidgets('Cancelling the sign-out keeps the session', (tester) async {
    usePhoneScreen(tester);
    SharedPreferences.setMockInitialValues({});
    await SessionManager.saveSession(UserRole.admin);

    await tester.pumpWidget(const MaterialApp(home: MyAdminProfileScreen()));
    await tester.scrollUntilVisible(find.text('Sign Out'), 300);
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsNothing);
    expect(await SessionManager.isLoggedIn(), isTrue);
  });

  testWidgets('Booking adds the appointment to My Appointments', (
    tester,
  ) async {
    usePhoneScreen(tester);
    final original = List.of(myappointments);
    final before = original.length;
    addTearDown(
      () =>
          myappointments
            ..clear()
            ..addAll(original),
    );

    await tester.pumpWidget(const MaterialApp(home: BookAppointmentScreen()));
    await tester.tap(find.text('11:00 AM'));
    await tester.pump();
    await tester.ensureVisible(find.text('Confirm Appointment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm Appointment'));
    await tester.pump();

    // While "sending", the button shows a spinner.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.text('Appointment Booked'), findsOneWidget);
    expect(myappointments.length, before + 1);
    expect(myappointments.where((a) => a.time == '11:00 AM'), hasLength(1));
  });

  testWidgets('The bell shows the number of unread notifications', (
    tester,
  ) async {
    const items = [
      NotificationItem(
        title: 'A',
        message: 'a',
        time: 'now',
        icon: Icons.info,
        color: Colors.blue,
        category: 'X',
      ),
      NotificationItem(
        title: 'B',
        message: 'b',
        time: 'now',
        icon: Icons.info,
        color: Colors.blue,
        category: 'X',
        isRead: true,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            actions: [
              NotificationBell(
                notifications: items,
                destination:
                    (_) => const NotificationsScreen(
                      filters: ['All'],
                      notifications: items,
                    ),
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('1'), findsOneWidget);
    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    expect(find.byType(NotificationsScreen), findsOneWidget);
  });

  group('NotificationsScreen', () {
    const notifications = [
      NotificationItem(
        title: 'Backup done',
        message: 'Nightly backup finished.',
        time: '1 hour ago',
        icon: Icons.cloud_done_outlined,
        color: Colors.green,
        category: 'System',
      ),
      NotificationItem(
        title: 'New doctor',
        message: 'A doctor was added.',
        time: '2 hours ago',
        icon: Icons.person_add_outlined,
        color: Colors.blue,
        category: 'Staff',
        isRead: true,
      ),
    ];

    Future<void> pumpScreen(WidgetTester tester) async {
      usePhoneScreen(tester);
      await tester.pumpWidget(
        const MaterialApp(
          home: NotificationsScreen(
            filters: ['All', 'System', 'Staff'],
            notifications: notifications,
          ),
        ),
      );
    }

    testWidgets('filters by category', (tester) async {
      await pumpScreen(tester);
      expect(find.text('Backup done'), findsOneWidget);
      expect(find.text('New doctor'), findsOneWidget);

      await tester.tap(find.text('Staff').first);
      await tester.pump();

      expect(find.text('Backup done'), findsNothing);
      expect(find.text('New doctor'), findsOneWidget);
    });

    testWidgets('"Mark all read" clears the unread count', (tester) async {
      await pumpScreen(tester);
      expect(find.textContaining('1 unread', findRichText: true), findsOne);

      await tester.tap(find.text('Mark all read'));
      await tester.pump();

      expect(find.textContaining('0 unread', findRichText: true), findsOne);
    });
  });
}
