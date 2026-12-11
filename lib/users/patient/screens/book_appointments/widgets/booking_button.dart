import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';

class BookingButton extends StatelessWidget {
  const BookingButton({super.key, required this.onTap, this.isLoading = false});

  final VoidCallback onTap;

  /// Shows a spinner and ignores taps while the booking is being sent.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child:
              isLoading
                  ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                  : const Text(
                    "Confirm Appointment",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
        ),
      ),
    );
  }
}
