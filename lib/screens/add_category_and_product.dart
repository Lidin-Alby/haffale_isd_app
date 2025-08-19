import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/models/category_and_products.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
import 'package:isd_application/widgets/product_controller_widget.dart';

class AddCategoryAndProduct extends StatefulWidget {
  const AddCategoryAndProduct({super.key, required this.incentive});
  final Incentive incentive;

  @override
  State<AddCategoryAndProduct> createState() => _AddCategoryAndProductState();
}

class _AddCategoryAndProductState extends State<AddCategoryAndProduct> {
  TextEditingController categoryController = TextEditingController();
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  Map<TextEditingController, Map<String, TextEditingController>>
  productControllers = {};
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable:
          _categoryAndProductViewModel.categoryAndProductSaveListenable,
      builder: (context, value, child) {
        if (value.status == CategoryAndProductSaveStatus.success) {
          _categoryAndProductViewModel.categoryAndProductSaveListenable.value =
              CategoryAndProductSaveState.initial();
          Navigator.of(context).pop(true);
        }
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            28,
            20,
            MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Add Category and Product',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    textCapitalization: TextCapitalization.words,

                    validator: (value) {
                      if (value!.trim().isEmpty) {
                        return 'This field is required';
                      }
                      return null;
                    },
                    controller: categoryController,
                    decoration: InputDecoration(
                      // isDense: true,
                      labelText: 'Category',
                    ),
                  ),
                  for (var productName in productControllers.keys)
                    ProductControllerWidget(
                      validator: (value) {
                        if (value!.trim().isEmpty) {
                          return 'This field is required';
                        }
                        return null;
                      },
                      productName: productName,
                      productDetails: productControllers[productName]!,

                      onPressed: (product) {
                        setState(() {
                          productControllers.remove(product);
                        });
                      },
                    ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        productControllers.addAll({
                          TextEditingController(): {
                            'incentiveAmt': TextEditingController(),
                          },
                        });
                      });
                    },
                    child: Icon(Icons.add),
                  ),
                  SizedBox(height: 10),
                  Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('Cancel'),
                      ),
                      value.status == CategoryAndProductSaveStatus.saving
                          ? CircularProgressIndicator()
                          : FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _categoryAndProductViewModel.saveCategory(
                                  widget.incentive.incentiveTitle,
                                  [
                                    CategoryAndProducts(
                                      category: categoryController.text.trim(),
                                      products: productControllers.map(
                                        (key, value) => MapEntry(
                                          key.text.trim(),
                                          ProductDetails(
                                            incentiveAmt: double.parse(
                                              value['incentiveAmt']!.text
                                                  .trim(),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                  false,
                                );
                              }
                            },
                            child: Text('Add'),
                          ),
                    ],
                  ),
                  if (value.status == CategoryAndProductSaveStatus.error)
                    Text(
                      value.error.toString(),
                      style: TextStyle(color: Colors.red),
                    ),
                  SizedBox(height: 60),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
