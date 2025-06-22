import 'package:flutter/material.dart';

class ProductControllerWidget extends StatelessWidget {
  const ProductControllerWidget({
    super.key,
    required this.product,
    required this.onPressed,
  });
  final Map product;
  final Function(Map product) onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: TextFormField(
            controller: product['productName'],
            decoration: InputDecoration(isDense: true, label: Text('Product')),
          ),
        ),
        Expanded(
          child: TextFormField(
            controller: product['incentiveAmt'],
            decoration: InputDecoration(
              isDense: true,
              label: Text('Incentive'),
            ),
          ),
        ),
        IconButton(
          onPressed: () => onPressed(product),
          icon: Icon(Icons.delete_outline, color: Colors.red),
        ),
      ],
    );
  }
}
