import 'package:flutter/material.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_switch_item.dart';

class RowSwitch extends StatelessWidget {
  const RowSwitch({super.key, required this.items, required this.onSelected});
  final List<RowSwitchItem> items;
  final Function(bool value) onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Color(0xffF3F4F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: List.generate(
          items.length,
          (index) => Expanded(
            child: InkWell(
              onTap: () => onSelected(index == 1),
              child: items[index],
            ),
          ),
        ),
      ),
    );
  }
}
