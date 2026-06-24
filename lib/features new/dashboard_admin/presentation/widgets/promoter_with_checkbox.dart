import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_container.dart';

class PromoterWithCheckbox extends StatelessWidget {
  const PromoterWithCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Row(
        spacing: 8,
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alex Rivera',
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
                            'Kottayam',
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
                          Icon(
                            Icons.person_outline,
                            size: 14,
                            color: Color(0xff434654),
                          ),
                          Text(
                            'Unassigned',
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
          Checkbox(value: true, onChanged: (value) {}),
        ],
      ),
    );
  }
}
