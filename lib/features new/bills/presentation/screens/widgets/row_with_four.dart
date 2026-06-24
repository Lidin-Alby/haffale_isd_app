import 'package:flutter/material.dart';

class RowWithFour extends StatelessWidget {
  const RowWithFour({
    super.key,
    required this.product,
    required this.value,
    required this.qty,
    required this.amount,
  });
  final String product;
  final double value;
  final int qty;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(product)),
        Expanded(child: Text('₹$value', textAlign: TextAlign.end)),
        Expanded(child: Text(qty.toString(), textAlign: TextAlign.end)),
        Expanded(child: Text('₹$amount', textAlign: TextAlign.end)),
      ],
    );
  }
}
