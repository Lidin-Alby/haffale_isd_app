// import 'package:flutter/material.dart';
// import 'package:isd_application/models/product.dart';
// import 'package:isd_application/viewModel/product_view_model.dart';

// class AddProductDialog extends StatefulWidget {
//   const AddProductDialog({super.key, required this.incentiveTitle});
//   final String incentiveTitle;

//   @override
//   State<AddProductDialog> createState() => _AddProductDialogState();
// }

// class _AddProductDialogState extends State<AddProductDialog> {
//   TextEditingController productName = TextEditingController();
//   TextEditingController incentiveAmt = TextEditingController();
//   // final ProductViewModel _productViewModel = ProductViewModel();

//   @override
//   Widget build(BuildContext context) {
//     print(widget.incentiveTitle);
//     return AlertDialog(
//       title: Text('Add Product'),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           TextFormField(
//             controller: productName,
//             decoration: InputDecoration(
//               label: Text('Product Name'),
//               isDense: true,
//             ),
//           ),
//           TextFormField(
//             controller: incentiveAmt,
//             decoration: InputDecoration(
//               label: Text('Incentive Amount'),
//               isDense: true,
//             ),
//           ),
//         ],
//       ),
//       actions: [
//         OutlinedButton(
//           onPressed: () => Navigator.of(context).pop(),
//           child: Text('Cancel'),
//         ),
//         FilledButton(
//           onPressed:
//               () => _productViewModel.addProduct(
//                 Product(
//                   productName: productName.text.trim(),
//                   incentiveAmt: double.parse(incentiveAmt.text.trim()),
//                 ),
//                 widget.incentiveTitle,
//               ),
//           child: Text('Save'),
//         ),
//       ],
//     );
//   }
// }
