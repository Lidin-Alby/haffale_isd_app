import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class FilterButton extends StatelessWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text('Pending', style: myFont.copyWith(fontSize: 16)),
    );
  }
}
