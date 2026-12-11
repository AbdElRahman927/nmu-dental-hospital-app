import 'package:intl/intl.dart';

/// The one date format of the app: "8 May 2026".
final DateFormat _display = DateFormat('d MMM yyyy');

String formatDate(DateTime date) => _display.format(date);

/// Formats a stored date ("2026-05-08") for display; returns "-" when
/// there is none, and the text unchanged when it is not a date.
String formatDateText(String? text) {
  if (text == null || text.isEmpty) return '-';
  final date = DateTime.tryParse(text);
  return date == null ? text : formatDate(date);
}

/// Short form for small spaces: "8 May".
String formatShortDateText(String? text) {
  final date = text == null ? null : DateTime.tryParse(text);
  return date == null ? '-' : DateFormat('d MMM').format(date);
}
