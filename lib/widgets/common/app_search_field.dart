import 'package:flutter/material.dart';

import 'package:dentist_hospital_system/theme/app_colors.dart';

/// The search field used by every list screen. Shows a clear button once
/// something is typed. [fillColor] should contrast with what is behind it:
/// grey on a white header, white on the grey page.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
    this.fillColor,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final Color? fillColor;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    );

    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onChanged: (value) {
        widget.onChanged(value);
        setState(() {});
      },
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: TextStyle(color: Colors.grey[400]),
        filled: true,
        fillColor: widget.fillColor ?? Colors.grey[100],
        prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
        suffixIcon:
            _controller.text.isEmpty
                ? null
                : IconButton(
                  tooltip: 'Clear search',
                  icon: Icon(Icons.close, color: Colors.grey[500]),
                  onPressed: _clear,
                ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

/// A search field on a white band, at the top of the staff list screens.
class SearchHeader extends StatelessWidget {
  const SearchHeader({super.key, required this.hint, required this.onChanged});

  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: AppSearchField(hint: hint, onChanged: onChanged),
    );
  }
}
