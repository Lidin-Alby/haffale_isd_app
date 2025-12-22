import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/bill_entry/bloc/bill_entry_bloc.dart';
import 'package:isd_application/features/bill_entry/bloc/item_bloc.dart';
import 'package:isd_application/models/category.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/widgets/item_widget.dart';

class Item extends StatefulWidget {
  const Item({super.key, required this.index, required this.categories});
  final int index;

  final List<Category> categories;

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  TextEditingController categoryController = TextEditingController();

  TextEditingController productController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
  TextEditingController valueController = TextEditingController();

  Product? selectedProduct;
  Category? selectedCategory;
  IncentiveType selectedIncentiveType = IncentiveType.individual;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List soldProducts = context.read<ItemBloc>().state.soldProducts;
    SoldProduct soldProduct = soldProducts[widget.index];

    if (soldProduct.categoryName.isNotEmpty) {
      selectedCategory = widget.categories.firstWhere(
        (element) => element.categoryName == soldProduct.categoryName,
      );
    }
    if (soldProduct.productName.isNotEmpty) {
      selectedProduct = selectedCategory!.products.firstWhere(
        (element) => element.productName == soldProduct.productName,
      );
    }
    selectedIncentiveType = soldProduct.incentiveType;
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              children: [
                Row(
                  spacing: 18,
                  children: [
                    Expanded(
                      child: FormField(
                        validator: (value) {
                          if (categoryController.text.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                        builder:
                            (field) => DropdownMenu(
                              errorText:
                                  field.hasError ? field.errorText : null,
                              initialSelection: selectedCategory,
                              controller: categoryController,
                              width: double.infinity,
                              enableSearch: true,
                              requestFocusOnTap: true,

                              label: Text(
                                'Category',
                                style: TextStyle(fontSize: 12),
                              ),
                              enableFilter: true,
                              inputDecorationTheme: InputDecorationTheme(
                                isCollapsed: true,
                              ),
                              dropdownMenuEntries:
                                  widget.categories
                                      .map(
                                        (e) => DropdownMenuEntry(
                                          value: e,
                                          label: e.categoryName,
                                        ),
                                      )
                                      .toList(),
                              onSelected: (value) {
                                if (value != selectedCategory) {
                                  selectedProduct = null;
                                }
                                setState(() {
                                  selectedCategory = value;
                                });
                                _updateValues();
                                // itemBloc.add(OnCategorySelected(value!));
                              },
                            ),
                      ),
                    ),
                    Expanded(
                      child: FormField(
                        validator: (value) {
                          if (productController.text.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },

                        builder:
                            (field) => DropdownMenu(
                              initialSelection: selectedProduct,
                              errorText:
                                  field.hasError ? field.errorText : null,
                              width: double.infinity,
                              controller: productController,
                              enableSearch: true,
                              requestFocusOnTap: true,

                              // textStyle: TextStyle(fontSize: 30),
                              label: Text(
                                'Product',
                                style: TextStyle(fontSize: 12),
                              ),
                              enableFilter: true,
                              inputDecorationTheme: InputDecorationTheme(
                                isDense: true,
                                isCollapsed: true,
                              ),
                              dropdownMenuEntries:
                                  selectedCategory == null
                                      ? []
                                      : selectedCategory!.products
                                          .map(
                                            (e) => DropdownMenuEntry(
                                              value: e,
                                              label: e.productName,
                                            ),
                                          )
                                          .toList(),
                              onSelected: (value) {
                                // setState(() {
                                selectedProduct = value as Product?;
                                // });
                                _updateValues();
                              },
                            ),
                      ),
                    ),
                  ],
                ),

                Row(
                  spacing: 18,
                  children: [
                    Expanded(
                      child: TextFormField(
                        validator: (value) {
                          if (qtyController.text.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        // onTapOutside: (event) => _updateValues(),
                        onTap: () {
                          qtyController.selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: qtyController.text.length,
                          );
                        },

                        onChanged: (value) => _updateValues(),
                        controller: qtyController,
                        decoration: InputDecoration(
                          labelStyle: TextStyle(fontSize: 12),
                          labelText: 'Qty',
                          isDense: true,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                        validator: (value) {
                          if (valueController.text.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        // onTapOutside: (event) => _updateValues(),
                        onChanged: (value) => _updateValues(),
                        onTap: () {
                          valueController.selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: valueController.text.length,
                          );
                        },

                        controller: valueController,
                        decoration: InputDecoration(
                          labelStyle: TextStyle(fontSize: 12),
                          labelText: 'Value',
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  spacing: 4,
                  children: [
                    Checkbox(
                      visualDensity: VisualDensity(horizontal: -4),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      value: soldProduct.incentiveType == IncentiveType.aging,
                      onChanged: (value) {
                        setState(() {
                          if (value!) {
                            selectedIncentiveType = IncentiveType.aging;
                          } else {
                            selectedIncentiveType = IncentiveType.individual;
                          }
                        });
                        // context.read<ItemBloc>().add(
                        //   OnIncentiveTypeSelected(selectedIncentiveType),
                        // );
                        _updateValues();
                      },
                    ),
                    Text('Aging'),

                    SizedBox(width: 16),
                    Checkbox(
                      visualDensity: VisualDensity(horizontal: -4),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      value: selectedIncentiveType == IncentiveType.combo,
                      onChanged: (value) {
                        setState(() {
                          if (value!) {
                            selectedIncentiveType = IncentiveType.combo;
                          } else {
                            selectedIncentiveType = IncentiveType.individual;
                          }
                        });
                        // itemBloc.add(
                        //   OnIncentiveTypeSelected(selectedIncentiveType),
                        // );
                        _updateValues();
                      },
                    ),
                    Text('Combo'),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 18),
          InkWell(
            onTap: () {
              context.read<BillEntryBloc>().add(
                OnDeleteProductFromBillEntryEvent(widget.index),
              );
              context.read<ItemBloc>().add(OnDelete(widget.index));
            },
            child: Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }

  _updateValues() {
    final qty = int.tryParse(qtyController.text.trim()) ?? 0;
    final value = int.tryParse(valueController.text.trim()) ?? 0;
    double incentiveAmt = 0;
    if (selectedProduct != null) {
      if (selectedIncentiveType == IncentiveType.aging) {
        incentiveAmt = selectedProduct!.agingAmt;
      } else if (selectedIncentiveType == IncentiveType.combo) {
        incentiveAmt = selectedProduct!.comboAmt;
      } else {
        incentiveAmt = selectedProduct!.incentiveAmt;
      }
    }

    final soldProduct = SoldProduct(
      productName: selectedProduct == null ? '' : selectedProduct!.productName,
      incentiveAmt: incentiveAmt,
      categoryName:
          selectedCategory == null ? '' : selectedCategory!.categoryName,
      qty: qty,
      value: value,
      incentiveType: selectedIncentiveType,
    );

    context.read<ItemBloc>().add(OnUpdateItem(soldProduct, widget.index));
  }
}
