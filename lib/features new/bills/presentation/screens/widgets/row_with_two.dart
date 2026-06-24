import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class RowWithTwo extends StatelessWidget {
  const RowWithTwo({super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: myFont.copyWith(
            color: Color(0xff434654),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: myFont.copyWith(fontWeight: FontWeight.w700, fontSize: 12),
        ),
      ],
    );
  }
}
