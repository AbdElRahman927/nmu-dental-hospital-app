import 'package:dentist_hospital_system/auth/patient_auth/patient_register_model.dart';
import 'package:dentist_hospital_system/auth/patient_auth/widgets/patient_register_button.dart';
import 'package:dentist_hospital_system/auth/patient_auth/widgets/patient_register_form.dart';
import 'package:dentist_hospital_system/auth/patient_auth/widgets/patient_register_header.dart';
import 'package:dentist_hospital_system/auth/patient_auth/widgets/patient_register_terms.dart';
import 'package:flutter/material.dart';

class PatientRegistrationScreen extends StatefulWidget {
  const PatientRegistrationScreen({super.key});

  @override
  State<PatientRegistrationScreen> createState() =>
      _PatientRegistrationScreenState();
}

class _PatientRegistrationScreenState extends State<PatientRegistrationScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();

  bool isPasswordVisible = true;
  bool isLoading = false;
  bool agreeToTerms = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void register() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      _showError("Please fill all the fields");
      return;
    }

    if (!emailController.text.contains('@')) {
      _showError("Please enter a valid email");
      return;
    }

    if (passwordController.text.trim().length < 8) {
      _showError("Password must be at least 8 characters");
      return;
    }

    if (!agreeToTerms) {
      _showError("You must agree to terms");
      return;
    }
    final patient = PatientRegistrationModel(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      phone: phoneController.text.trim(),
    );

    // TODO(backend): send patient.toJson() to the registration endpoint.
    debugPrint('Registration submitted for ${patient.email}');

    _showError("Registration submitted. You can log in once approved.");
    Navigator.pop(context); // back to login
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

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
                const RegisterHeader(),

                const SizedBox(height: 20),

                RegisterInputField(
                  label: "Full Name",
                  icon: Icons.person,
                  controller: nameController,
                ),

                const SizedBox(height: 15),

                RegisterInputField(
                  label: "Email",
                  icon: Icons.email,
                  controller: emailController,
                ),

                const SizedBox(height: 15),

                RegisterInputField(
                  label: "Phone",
                  icon: Icons.phone,
                  controller: phoneController,
                ),

                const SizedBox(height: 15),

                RegisterInputField(
                  label: "Password",
                  icon: Icons.lock,
                  controller: passwordController,
                  obscure: isPasswordVisible,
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

                const SizedBox(height: 10),

                RegisterTerms(
                  value: agreeToTerms,
                  onChanged: (v) => setState(() => agreeToTerms = v ?? false),
                ),

                const SizedBox(height: 10),

                RegisterButton(onPressed: register, isLoading: isLoading),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
