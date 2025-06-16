import 'package:flutter/material.dart';

class MyDropdownField extends StatelessWidget {
  const MyDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.items,
  });
  final String label;
  final String? value;
  final List<DropdownMenuItem> items;
  final Function(String? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2),
          child: Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),

        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(25, 0, 0, 0),
            borderRadius: BorderRadius.circular(6),
          ),
          child: DropdownButton(
            padding: EdgeInsets.only(left: 8),
            underline: Text(''),

            isExpanded: true,
            items: items,
            onChanged: (value) => onChanged(value),
            value: value,
          ),
        ),
      ],
    );
  }
}
