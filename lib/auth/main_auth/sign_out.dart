import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/auth/main_auth/app_session.dart';
import 'package:dentist_hospital_system/auth/main_auth/login_screen.dart';
import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';

/// Clears the saved session and returns to the login screen,
/// removing every other screen from the back stack.
Future<void> signOut(BuildContext context) async {
  final navigator = Navigator.of(context);
  await SessionManager.logout();
  AppSession.currentRole = null;

  navigator.pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const LoginScreen()),
    (route) => false,
  );
}

/// Asks "Sign out?" first, then signs out if the user confirms.
Future<void> confirmSignOut(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder:
        (context) => AlertDialog(
          backgroundColor: Colors.white,
          title: const Text('Sign out?'),
          content: const Text('You will need to sign in again to use the app.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Sign Out'),
            ),
          ],
        ),
  );

  if (confirmed == true && context.mounted) await signOut(context);
}
