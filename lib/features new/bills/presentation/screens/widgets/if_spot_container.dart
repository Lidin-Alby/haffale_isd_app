import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';

class IfSpotContainer extends StatelessWidget {
  const IfSpotContainer({super.key, required this.spotName});
  final String spotName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffDBE1FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xffB4C5F8)),
      ),
      child: Row(
        spacing: 16,
        children: [
          Icon(Icons.stars, color: Color(0xff1A56DB), size: 36),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SUBMISSION CATEGORY',
                style: myFont.copyWith(
                  color: Color(0xff2C3F71),
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              Text(
                'Spot Submission',
                style: myFont.copyWith(
                  color: Color(0xff00174D),
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Submitted for: ',
                    style: myFont.copyWith(color: Color(0xff00174D)),
                  ),
                  Text(
                    spotName,
                    style: myFont.copyWith(
                      color: Color(0xff00174D),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
