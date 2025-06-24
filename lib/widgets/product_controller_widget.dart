import 'package:flutter/material.dart';

class ProductControllerWidget extends StatelessWidget {
  const ProductControllerWidget({
    super.key,
    required this.productName,
    required this.onPressed,
    required this.validator,
    required this.productDetails,
  });
  final TextEditingController productName;
  final Map<String, TextEditingController> productDetails;
  final Function(String? value) validator;
  final Function(String product) onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: TextFormField(
            validator: (value) => validator(value),
            controller: productName,
            decoration: InputDecoration(isDense: true, label: Text('Product')),
          ),
        ),
        Expanded(
          child: TextFormField(
            validator: (value) => validator(value),
            controller: productDetails['incentiveAmt'],
            decoration: InputDecoration(
              isDense: true,
              label: Text('Incentive'),
            ),
          ),
        ),
        IconButton(
          onPressed: () => onPressed(productName.text.trim()),
          icon: Icon(Icons.delete_outline, color: Colors.red),
        ),
      ],
    );
  }
}
