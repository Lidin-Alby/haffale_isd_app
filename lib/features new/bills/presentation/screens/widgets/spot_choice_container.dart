import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_switch.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_switch_item.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class SpotChoiceContainer extends StatefulWidget {
  const SpotChoiceContainer({
    super.key,
    required this.controller,
    required this.onSelected,
  });
  final TextEditingController controller;
  final Function(bool value) onSelected;

  @override
  State<SpotChoiceContainer> createState() => _SpotChoiceContainerState();
}

class _SpotChoiceContainerState extends State<SpotChoiceContainer> {
  final ValueNotifier<bool> isSpotNotifier = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isSpotNotifier,
      builder: (context, value, child) {
        return AnimatedSize(
          duration: Duration(milliseconds: 300),
          child: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: Theme.of(context).colorScheme.secondary,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Submission For',
                  style: myFont.copyWith(fontWeight: FontWeight.w500),
                ),
                RowSwitch(
                  onSelected: (value) {
                    isSpotNotifier.value = value;
                  },
                  items: [
                    RowSwitchItem(label: 'Myself', selected: !value),
                    RowSwitchItem(label: 'Spot', selected: value),
                  ],
                ),
                if (value)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: MyTextField(
                      controller: widget.controller,
                      label: 'Spot Name',
                      placeholder: 'Enter person\'s name',
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
