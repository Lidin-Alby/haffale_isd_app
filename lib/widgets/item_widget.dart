import 'package:flutter/material.dart';
import 'package:isd_application/models/category_and_products.dart';

class ItemWidget extends StatefulWidget {
  const ItemWidget({
    super.key,
    required this.categoriesAndProducts,
    required this.onSelect,
    required this.onDelete,
  });
  final List<CategoryAndProducts> categoriesAndProducts;
  final Function(Key key) onDelete;
  final Function(
    String categoryName,
    String productName,
    double incentiveAmt,
    int qty,
    int value,
  )
  onSelect;

  @override
  State<ItemWidget> createState() => _ItemWidgetState();
}

class _ItemWidgetState extends State<ItemWidget> {
  TextEditingController productController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
  TextEditingController valueController = TextEditingController();
  String? selectedCategory;
  String? selectedProduct;
  @override
  Widget build(BuildContext context) {
    CategoryAndProducts? categoryAndproducts;
    if (selectedCategory != null) {
      categoryAndproducts = widget.categoriesAndProducts.firstWhere(
        (element) => element.category == selectedCategory,
      );
    }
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
                      child: DropdownMenu(
                        width: double.infinity,
                        enableSearch: true,
                        requestFocusOnTap: true,

                        // textStyle: TextStyle(fontSize: 14),
                        label: Text('Category', style: TextStyle(fontSize: 12)),
                        enableFilter: true,
                        inputDecorationTheme: InputDecorationTheme(
                          isCollapsed: true,
                        ),
                        dropdownMenuEntries:
                            widget.categoriesAndProducts
                                .map(
                                  (e) => DropdownMenuEntry(
                                    value: e.category,
                                    label: e.category,
                                  ),
                                )
                                .toList(),
                        onSelected: (value) {
                          setState(() {
                            selectedCategory = value;
                            productController.text = '';
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: DropdownMenu(
                        width: double.infinity,
                        controller: productController,
                        enableSearch: true,
                        requestFocusOnTap: true,

                        // textStyle: TextStyle(fontSize: 30),
                        label: Text('Product', style: TextStyle(fontSize: 12)),
                        enableFilter: true,
                        inputDecorationTheme: InputDecorationTheme(
                          isDense: true,
                          isCollapsed: true,
                        ),
                        dropdownMenuEntries:
                            categoryAndproducts == null
                                ? []
                                : categoryAndproducts.products.keys
                                    .map(
                                      (e) =>
                                          DropdownMenuEntry(value: e, label: e),
                                    )
                                    .toList(),
                        onSelected: (value) {
                          int qty =
                              qtyController.text.trim().isNotEmpty
                                  ? int.parse(qtyController.text.trim())
                                  : 0;
                          int val =
                              qtyController.text.trim().isNotEmpty
                                  ? int.parse(qtyController.text.trim())
                                  : 0;
                          if (categoryAndproducts != null) {
                            widget.onSelect(
                              selectedCategory!,
                              productController.text.trim(),
                              categoryAndproducts.products[value]!.incentiveAmt,
                              qty,
                              val,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),

                Row(
                  spacing: 18,
                  children: [
                    Expanded(
                      child: TextFormField(
                        keyboardType: TextInputType.number,

                        onChanged: (value) {
                          String product = productController.text.trim();
                          int val =
                              valueController.text.trim().isNotEmpty
                                  ? int.parse(qtyController.text.trim())
                                  : 0;
                          if (categoryAndproducts != null &&
                              product.isNotEmpty) {
                            widget.onSelect(
                              selectedCategory!,
                              product,
                              categoryAndproducts
                                  .products[product]!
                                  .incentiveAmt,
                              int.parse(qtyController.text.trim()),
                              val,
                            );
                          }
                        },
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
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          String product = productController.text.trim();
                          int qty =
                              qtyController.text.trim().isNotEmpty
                                  ? int.parse(qtyController.text.trim())
                                  : 0;

                          if (categoryAndproducts != null &&
                              product.isNotEmpty) {
                            widget.onSelect(
                              selectedCategory!,
                              product,
                              categoryAndproducts
                                  .products[product]!
                                  .incentiveAmt,
                              qty,
                              int.parse(valueController.text.trim()),
                            );
                          }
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
              ],
            ),
          ),
          SizedBox(width: 18),
          InkWell(
            onTap: () => widget.onDelete(widget.key!),
            child: Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
