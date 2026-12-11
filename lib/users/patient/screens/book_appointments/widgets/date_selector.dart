import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';

class DateSelector extends StatelessWidget {
  const DateSelector({
    super.key,
    required this.selectedDate,
    required this.onDatePicked,
    required this.firstDate,
  });

  /// The earliest day that can be booked.
  final DateTime firstDate;

  final DateTime selectedDate;
  final Function(DateTime) onDatePicked;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: firstDate,
          lastDate: firstDate.add(const Duration(days: 30)),
        );

        if (picked != null) onDatePicked(picked);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                DateFormat('d MMMM yyyy').format(selectedDate),
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(Icons.expand_more, color: Colors.grey[500]),
          ],
        ),
      ),
    );
  }
}
