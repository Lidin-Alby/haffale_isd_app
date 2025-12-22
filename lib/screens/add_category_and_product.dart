import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/productDetails.dart';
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
  PlatformFile? csvFile;
  int _selectedIndex = 0;

  addWithCSV() async {
    final String rawData;
    if (!kIsWeb) {
      final file = File(csvFile!.path!);
      final rawBytes = await file.readAsBytes();
      rawData = String.fromCharCodes(rawBytes);
    } else {
      final rawBytes = csvFile!.bytes;
      rawData = String.fromCharCodes(rawBytes!);
    }

    List categories = CsvToListConverter().convert(rawData);
    List subList = categories.sublist(1);

    Map<String, Map> json = {};
    for (List categoryRow in subList) {
      final category = categoryRow[0];

      if (!json.containsKey(category)) {
        json[category] = {};
      }

      json[category]!.addAll({
        categoryRow[1]: {
          'incentiveAmt': double.parse(categoryRow[2].toString()),
          'comboAmt': double.parse(categoryRow[3].toString()),
          'agingAmt': double.parse(categoryRow[4].toString()),
        },
      });
    }
    List<CategoryAndProducts> categoriesAndProducts = [];
    for (var products in json.entries) {
      categoriesAndProducts.add(
        CategoryAndProducts(
          category: products.key,
          products: products.value.map(
            (key, value) => MapEntry(key, ProductDetails.fromJson(value)),
          ),
        ),
      );
    }
    await _categoryAndProductViewModel.saveCategory(
      widget.incentive.incentiveTitle,
      categoriesAndProducts,
      false,
    );
  }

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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        if (_selectedIndex == 1) {
                          setState(() {
                            _selectedIndex = 0;
                          });
                        }
                      },
                      child: Column(
                        children: [
                          Text(
                            'Manual',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (_selectedIndex == 0) Divider(thickness: 2),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        if (_selectedIndex == 0) {
                          setState(() {
                            _selectedIndex = 1;
                          });
                        }
                      },
                      child: Column(
                        children: [
                          Text(
                            'File',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (_selectedIndex == 1) Divider(thickness: 2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              _selectedIndex == 0
                  ? Flexible(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 16),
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
                                labelText: 'Category',
                              ),
                            ),
                            SizedBox(height: 12),
                            for (var productName in productControllers.keys)
                              ProductControllerWidget(
                                validator: (value) {
                                  if (value!.trim().isEmpty) {
                                    return 'This field is required';
                                  }
                                  return null;
                                },
                                productName: productName,
                                productDetails:
                                    productControllers[productName]!,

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
                                      'comboAmt': TextEditingController(),
                                      'agingAmt': TextEditingController(),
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
                                value.status ==
                                        CategoryAndProductSaveStatus.saving
                                    ? CircularProgressIndicator()
                                    : FilledButton(
                                      onPressed: () {
                                        if (_formKey.currentState!.validate()) {
                                          _categoryAndProductViewModel.saveCategory(
                                            widget.incentive.incentiveTitle,
                                            [
                                              CategoryAndProducts(
                                                category:
                                                    categoryController.text
                                                        .trim(),
                                                products: productControllers.map(
                                                  (key, value) => MapEntry(
                                                    key.text.trim(),
                                                    ProductDetails(
                                                      incentiveAmt: double.parse(
                                                        value['incentiveAmt']!
                                                            .text
                                                            .trim(),
                                                      ),
                                                      comboAmt: double.parse(
                                                        value['comboAmt']!.text
                                                            .trim(),
                                                      ),
                                                      agingAmt: double.parse(
                                                        value['agingAmt']!.text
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
                            if (value.status ==
                                CategoryAndProductSaveStatus.error)
                              Text(
                                value.error.toString(),
                                style: TextStyle(color: Colors.red),
                              ),
                            SizedBox(height: 60),
                          ],
                        ),
                      ),
                    ),
                  )
                  : Flexible(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 26),
                        ElevatedButton(
                          onPressed: () async {
                            FilePickerResult? result = await FilePicker.platform
                                .pickFiles(
                                  type: FileType.custom,
                                  allowedExtensions: ['csv'],
                                );
                            if (result != null) {
                              setState(() {
                                csvFile = result.files.single;
                              });
                            }
                          },
                          child: Text('Pick File'),
                        ),
                        SizedBox(height: 8),
                        if (csvFile != null) Text(csvFile!.name),
                        SizedBox(height: 180),
                        value.status == CategoryAndProductSaveStatus.saving
                            ? CircularProgressIndicator()
                            : Row(
                              spacing: 8,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancel'),
                                ),
                                FilledButton(
                                  onPressed: addWithCSV,
                                  child: Text('Upload'),
                                ),
                              ],
                            ),
                        SizedBox(height: 60),
                      ],
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }
}
