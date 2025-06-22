import 'package:flutter/material.dart';

class ProductControllerWidget extends StatelessWidget {
  const ProductControllerWidget({
    super.key,
    required this.product,
    required this.onPressed,
    required this.validator,
  });
  final Map product;
  final Function(String? value) validator;
  final Function(Map product) onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: TextFormField(
            validator: (value) => validator(value),
            controller: product['productName'],
            decoration: InputDecoration(isDense: true, label: Text('Product')),
          ),
        ),
        Expanded(
          child: TextFormField(
            validator: (value) => validator(value),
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
