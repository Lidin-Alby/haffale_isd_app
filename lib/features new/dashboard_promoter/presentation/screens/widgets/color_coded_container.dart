import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class ColorCodedContainer extends StatelessWidget {
  const ColorCodedContainer({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.title,
    required this.value,
    required this.iconData,
    required this.borderColor,
  });
  final Color primaryColor;
  final Color secondaryColor;
  final String title;
  final int value;
  final IconData iconData;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
        color: secondaryColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,
                style: myFont.copyWith(
                  fontSize: 12,
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value.toString(),
                style: myFont.copyWith(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
          Icon(iconData, color: primaryColor, fill: 1),
        ],
      ),
    );
  }
}
