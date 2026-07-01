import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
  });
  final String label;
  final Icon? icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
          textStyle: myFont.copyWith(
            inherit: true,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        onPressed: onPressed,

        label: Text(label),
        icon: icon,
      ),
    );
  }
}
