import 'package:dentist_hospital_system/auth/patient_auth/patient_register_screen.dart';
import 'package:dentist_hospital_system/users/admin/screens/admin_dashboard.dart';
import 'package:dentist_hospital_system/users/doctor/screens/doctor_dashboard.dart';
import 'package:dentist_hospital_system/users/patient/screens/patient_home/patient_home_screen.dart';
import 'package:dentist_hospital_system/users/student/screens/student_dashboard.dart';
import 'package:dentist_hospital_system/auth/main_auth/app_session.dart';
import 'package:dentist_hospital_system/auth/main_auth/demo_accounts.dart';
import 'package:dentist_hospital_system/auth/main_auth/session_manager.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';
import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordVisible = true;
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// ================= LOGIN LOGIC =================
  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError("Please enter email and password");
      return;
    }

    setState(() => isLoading = true);

    await Future.delayed(const Duration(milliseconds: 500)); // simulate delay

    final role = roleForCredentials(email, password);

    if (role == null) {
      if (!mounted) return;
      setState(() => isLoading = false);
      _showError("Wrong email or password");
      return;
    }

    /// Save session
    await SessionManager.saveSession(role);
    AppSession.currentRole = role;

    if (!mounted) return;

    /// Navigate
    _navigateToDashboard(role);
  }

  /// ================= NAVIGATION =================
  void _navigateToDashboard(UserRole role) {
    Widget screen;

    switch (role) {
      case UserRole.admin:
        screen = const AdminDashboard();
        break;
      case UserRole.doctor:
        screen = const DoctorDashboard();
        break;
      case UserRole.student:
        screen = const StudentDashboard();
        break;
      case UserRole.patient:
        screen = PatientHomeScreen();
        break;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  /// ================= ERROR =================
  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  /// ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/t-6.jpg'),
            fit: BoxFit.cover,
            opacity: 0.6,
          ),
        ),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            width: MediaQuery.of(context).size.width * 0.85,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  color: Colors.black.withValues(alpha: 0.2),
                ),
              ],
            ),
            child: ListView(
              shrinkWrap: true,
              children: [
                Image.asset(
                  "images/hospital_logo.png",
                  width: 180,
                  height: 180,
                ),

                const SizedBox(height: 20),

                const Text(
                  "NMU Dental Hospital",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 25),

                /// EMAIL
                TextField(
                  cursorColor: AppColors.primary,
                  controller: emailController,
                  decoration: _inputDecoration("Email", Icons.email_outlined),
                ),

                const SizedBox(height: 15),

                /// PASSWORD
                TextField(
                  controller: passwordController,
                  obscureText: isPasswordVisible,
                  cursorColor: AppColors.primary,
                  decoration: _inputDecoration(
                    "Password",
                    Icons.lock_outline,
                    suffix: IconButton(
                      tooltip:
                          isPasswordVisible ? 'Show password' : 'Hide password',
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// LOGIN BUTTON
                ElevatedButton(
                  onPressed: isLoading ? null : login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    disabledBackgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:
                      isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                            "Login",
                            style: TextStyle(color: Colors.white),
                          ),
                ),

                const SizedBox(height: 10),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.black),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PatientRegistrationScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Register as a patient",
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    String label,
    IconData icon, {
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.black),
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }
}
