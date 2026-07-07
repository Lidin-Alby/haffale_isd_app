import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/all_bills_screen.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/promoter_summary.dart';

class PromoterCard extends StatelessWidget {
  const PromoterCard({super.key, required this.promoterSummary});
  final PromoterSummary promoterSummary;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => AllBillsScreen(myUser: promoterSummary.myUser),
            ),
          ),
      child: Ink(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  promoterSummary.myUser.fullName,
                  style: myFont.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '${promoterSummary.pending} Pending',
                  style: myFont.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Color(0xff434654),
                  ),
                ),
              ],
            ),
            Spacer(),
            Column(
              children: [
                Text(
                  'Total Value',
                  style: myFont.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Color(0xff434654),
                  ),
                ),
                Text(
                  '₹${promoterSummary.saleValue}',
                  style: myFont.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            SizedBox(width: 16),
            Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }
}
