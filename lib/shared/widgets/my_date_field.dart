import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';

class MyDateField extends StatefulWidget {
  const MyDateField({
    super.key,
    this.label,
    this.icon,
    this.placeholder,
    this.fillColor = const Color(0xffF3F4F5),
    required this.onSelected,
  });
  final String? label;
  final Widget? icon;
  final String? placeholder;
  final Color fillColor;
  final Function(DateTime date) onSelected;

  @override
  State<MyDateField> createState() => _MyDateFieldState();
}

class _MyDateFieldState extends State<MyDateField> {
  TextEditingController dateController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          Text(
            widget.label!,
            style: myFont.copyWith(
              fontWeight: FontWeight.w500,
              color: Color(0xff434654),
            ),
          ),

        TextField(
          showCursor: false,
          readOnly: true,
          controller: dateController,
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              firstDate: DateTime(2024),
              lastDate: DateTime.now(),
              initialDate: DateTime.now(),
            );
            if (date != null) {
              widget.onSelected(date);
              dateController.text = DateFormat('dd-MM-yyyy').format(date);
            }
          },

          decoration: InputDecoration(
            prefixIcon: widget.icon,

            floatingLabelBehavior: FloatingLabelBehavior.never,
            isDense: true,
            hintText: widget.placeholder,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff6B7280)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff6B7280), width: 2),
            ),
            border: OutlineInputBorder(),
            fillColor: widget.fillColor,
            filled: true,
          ),
        ),
      ],
    );
  }
}
