import 'package:flutter/material.dart';

enum IncentiveType {
  defaultAmt(
    label: 'Default',
    iconData: Icons.info_outline,
    color: Color(0xffD3E5F5),
  ),
  combo(
    label: 'Combo',
    iconData: Icons.check_circle_outline_outlined,
    color: Color(0xffEADCFF),
  ),
  aging(
    label: 'Aging',
    iconData: Icons.trending_up_rounded,
    color: Color(0xffFFDAD6),
  );

  final String label;
  final IconData iconData;
  final Color color;

  const IncentiveType({
    required this.label,
    required this.iconData,
    required this.color,
  });
}
