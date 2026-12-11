import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

class RegisterTerms extends StatelessWidget {
  final bool value;
  final Function(bool?) onChanged;

  const RegisterTerms({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primary,
        ),
        const Expanded(
          child: Text(
            "I agree to Terms & Conditions",
            style: TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }
}
