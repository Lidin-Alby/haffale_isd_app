import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class ProductLabelWidget extends StatelessWidget {
  const ProductLabelWidget({super.key, required this.label, this.value});
  final String label;
  final dynamic value;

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
        Text('₹ $value'),
      ],
    );
  }
}
