import 'package:flutter/material.dart';

class AddProductDialog extends StatefulWidget {
  const AddProductDialog({super.key});

  @override
  State<AddProductDialog> createState() => _AddProductDialogState();
}

class _AddProductDialogState extends State<AddProductDialog> {
  TextEditingController productName = TextEditingController();
  TextEditingController incentiveAmt = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Product'),
      content: Column(
        children: [
          SizedBox(
            width: 50,
            child: TextFormField(
              decoration: InputDecoration(label: Text('Product Name')),
            ),
          ),
          SizedBox(
            width: 50,
            child: TextFormField(
              decoration: InputDecoration(label: Text('Incentive Amount')),
            ),
          ),
        ],
      ),
    );
  }
}
