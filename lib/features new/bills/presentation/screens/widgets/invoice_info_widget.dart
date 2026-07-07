import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class InvoiceInfoWidget extends StatelessWidget {
  const InvoiceInfoWidget({
    super.key,
    required this.label,
    required this.value,
  });
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: myFont.copyWith(fontSize: 10, fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: myFont.copyWith(fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ],
    );
  }
}
