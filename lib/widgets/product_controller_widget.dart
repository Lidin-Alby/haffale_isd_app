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
  final Function(TextEditingController product) onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[350],
              borderRadius: BorderRadius.circular(6),
            ),
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.all(6),

            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        textCapitalization: TextCapitalization.words,
                        validator: (value) => validator(value),
                        controller: productName,
                        decoration: InputDecoration(
                          isDense: true,
                          label: Text('Product'),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        validator: (value) => validator(value),
                        controller: productDetails['incentiveAmt'],
                        decoration: InputDecoration(
                          isDense: true,
                          label: Text('Individual'),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        validator: (value) => validator(value),
                        controller: productDetails['comboAmt'],
                        decoration: InputDecoration(
                          isDense: true,
                          label: Text('Combo Amount'),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),

                    Expanded(
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        validator: (value) => validator(value),
                        controller: productDetails['agingAmt'],
                        decoration: InputDecoration(
                          isDense: true,
                          label: Text('Aging Amount'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 28),
          child: IconButton(
            onPressed: () => onPressed(productName),
            icon: Icon(Icons.delete_outline, color: Colors.red),
          ),
        ),
      ],
    );
  }
}
