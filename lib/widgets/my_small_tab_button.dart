import 'package:flutter/material.dart';

class MySmallTabButton extends StatelessWidget {
  const MySmallTabButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final Function(bool value) onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(!selected),
      child: Container(
        decoration: BoxDecoration(
          border: selected ? Border(bottom: BorderSide(width: 2)) : null,
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
