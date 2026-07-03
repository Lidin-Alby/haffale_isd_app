import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class MyDropdownField<T extends Object?> extends StatelessWidget {
  const MyDropdownField({
    super.key,
    required this.label,
    required this.dropdownEntries,
    required this.onSelected,
    this.enable = true,
  });
  final String label;
  final List<DropdownMenuEntry<T>> dropdownEntries;
  final ValueChanged<T?> onSelected;
  final bool enable;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: myFont.copyWith(
            fontWeight: FontWeight.w500,
            color: Color(0xff434654),
          ),
        ),
        DropdownMenu(
          enabled: enable,
          enableFilter: true,
          hintText: 'Select option',
          requestFocusOnTap: true,
          onSelected: (value) => onSelected(value),
          expandedInsets: EdgeInsets.zero,
          dropdownMenuEntries: dropdownEntries,

          inputDecorationTheme: InputDecorationTheme(
            constraints: BoxConstraints(maxHeight: 48),
            isDense: true,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff6B7280)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff6B7280), width: 2),
            ),
            fillColor: Color(0xffF3F4F5),
            filled: true,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
