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
  )
  onSelect;

  @override
  State<ItemWidget> createState() => _ItemWidgetState();
}

class _ItemWidgetState extends State<ItemWidget> {
  TextEditingController productController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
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
    return Row(
      spacing: 12,
      children: [
        Expanded(
          flex: 2,
          child: DropdownMenu(
            // controller: productController,
            enableSearch: true,
            requestFocusOnTap: true,
            textStyle: TextStyle(fontSize: 14),

            // errorText: productError ? 'select a product' : null,
            label: Text('Category', style: TextStyle(fontSize: 12)),
            enableFilter: true,
            inputDecorationTheme: InputDecorationTheme(
              // isDense: true,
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

                // if (categoryAndproducts != null) {
                //   String product = productController.text.trim();
                //   print(product);
                //   widget.onSelect(
                //     product,
                //     categoryAndproducts.products[product]!.incentiveAmt,
                //     0,
                //   );
                // }
              });
            },
          ),
        ),
        Expanded(
          flex: 2,
          child: DropdownMenu(
            controller: productController,
            enableSearch: true,
            requestFocusOnTap: true,
            textStyle: TextStyle(fontSize: 14),

            // errorText: productError ? 'select a product' : null,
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
                        .map((e) => DropdownMenuEntry(value: e, label: e))
                        .toList(),
            onSelected: (value) {
              int qty =
                  qtyController.text.trim().isNotEmpty
                      ? int.parse(qtyController.text.trim())
                      : 0;
              if (categoryAndproducts != null) {
                widget.onSelect(
                  selectedCategory!,
                  productController.text.trim(),
                  categoryAndproducts.products[value]!.incentiveAmt,
                  qty,
                );
              }
            },
          ),
        ),
        Expanded(
          flex: 1,
          child: TextFormField(
            keyboardType: TextInputType.number,
            onChanged: (value) {
              String product = productController.text.trim();
              if (categoryAndproducts != null && product.isNotEmpty) {
                widget.onSelect(
                  selectedCategory!,
                  product,
                  categoryAndproducts.products[product]!.incentiveAmt,
                  int.parse(qtyController.text.trim()),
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
        InkWell(
          onTap: () => widget.onDelete(widget.key!),
          child: Icon(Icons.delete_outline),
        ),
      ],
    );
  }
}
