import 'package:flutter/material.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_with_two.dart';

class IfPaidContainer extends StatelessWidget {
  const IfPaidContainer({super.key, required this.transactionId});
  final String transactionId;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffE1E3E4),
        border: Border.all(color: Color(0xff737686)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        spacing: 8,
        children: [
          RowWithTwo(title: 'TRANSACTION ID', value: transactionId),
          RowWithTwo(title: 'PAYMENT STATUS', value: 'Deposited'),
        ],
      ),
    );
  }
}
