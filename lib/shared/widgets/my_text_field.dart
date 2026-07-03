import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    this.label,
    this.placeholder,
    this.fillColor = const Color(0xffF3F4F5),
    this.icon,
    this.controller,
    this.onChanged,
  });
  final String? label;
  final Widget? icon;
  final String? placeholder;
  final Color fillColor;
  final TextEditingController? controller;
  final Function(String value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Text(
            label!,
            style: myFont.copyWith(
              fontWeight: FontWeight.w500,
              color: Color(0xff434654),
            ),
          ),

        TextField(
          onChanged: onChanged,
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: icon,

            floatingLabelBehavior: FloatingLabelBehavior.never,
            isDense: true,
            hintText: placeholder,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff6B7280)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff6B7280), width: 2),
            ),
            border: OutlineInputBorder(),
            fillColor: fillColor,
            filled: true,
          ),
        ),
      ],
    );
  }
}
