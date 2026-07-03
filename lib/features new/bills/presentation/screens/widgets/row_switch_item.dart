import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class RowSwitchItem extends StatelessWidget {
  const RowSwitchItem({super.key, required this.label, required this.selected});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      // alignment: Alignment.center,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color:
            selected
                ? Theme.of(context).colorScheme.primary
                : Color(0xffF3F4F5),
      ),
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: Duration(milliseconds: 200),
          style: myFont.copyWith(
            color: selected ? Colors.white : Color(0xff555F6D),
            fontWeight: FontWeight.w600,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
