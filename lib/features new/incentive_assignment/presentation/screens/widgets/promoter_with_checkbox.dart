import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_container.dart';

class PromoterWithCheckbox extends StatelessWidget {
  const PromoterWithCheckbox({
    super.key,
    required this.promoter,
    required this.selected,
    required this.assignedValue,
    required this.onChanged,
    required this.icon,
  });
  final MyUser promoter;
  final bool selected;
  final String? assignedValue;
  final IconData icon;
  final Function(bool? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  promoter.fullName,
                  style: myFont.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  spacing: 6,
                  children: [
                    Expanded(
                      child: Row(
                        spacing: 2,

                        children: [
                          Icon(
                            Icons.place_outlined,
                            size: 14,
                            color: Color(0xff434654),
                          ),
                          Text(
                            '${promoter.city}, ${promoter.district}',
                            style: myFont.copyWith(
                              color: Color(0xff434654),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        spacing: 2,

                        children: [
                          Icon(icon, size: 14, color: Color(0xff434654)),
                          Text(
                            assignedValue == null || assignedValue == ''
                                ? 'unassigned'
                                : assignedValue!,
                            style: myFont.copyWith(
                              color: Color(0xff434654),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Checkbox(value: selected, onChanged: onChanged),
        ],
      ),
    );
  }
}
