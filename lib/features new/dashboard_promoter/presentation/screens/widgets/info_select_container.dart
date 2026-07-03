import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class InfoSelectContainer extends StatelessWidget {
  const InfoSelectContainer({
    super.key,
    required this.selected,
    required this.iconData,
    required this.title,
    required this.amount,
    required this.progressValue,
    required this.onTap,
  });
  final IconData iconData;
  final String title;
  final double amount;
  final double progressValue;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(
            width: selected ? 1.5 : 1,
            color:
                selected
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.secondary,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Row(
              spacing: 4,
              children: [
                Icon(
                  iconData,
                  color:
                      selected
                          ? Theme.of(context).colorScheme.primary
                          : Color.fromARGB(255, 135, 135, 135),
                ),
                Text(
                  title,
                  style: myFont.copyWith(
                    fontWeight: FontWeight.w600,
                    letterSpacing: .7,
                    fontSize: 16,
                    color:
                        selected
                            ? Theme.of(context).colorScheme.primary
                            : Color.fromARGB(255, 135, 135, 135),
                  ),
                ),
              ],
            ),
            Text(
              '₹$amount',
              style: myFont.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: selected ? null : Color.fromARGB(255, 92, 94, 95),
              ),
            ),
            LinearProgressIndicator(
              value: progressValue,
              borderRadius: BorderRadius.circular(4),
              minHeight: 5,
              color:
                  selected
                      ? Theme.of(context).colorScheme.primary
                      : Color.fromARGB(255, 135, 135, 135),
              backgroundColor: Color.fromARGB(255, 221, 221, 221),
            ),
          ],
        ),
      ),
    );
  }
}
