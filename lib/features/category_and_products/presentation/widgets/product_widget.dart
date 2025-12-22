import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/new_category_bloc.dart';
import 'package:isd_application/models/product.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({
    super.key,
    required this.product,
    required this.index,
    required this.isNewCategory,
  });
  final Product product;
  final int index;
  final bool isNewCategory;

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  TextEditingController productNameController = TextEditingController();
  TextEditingController incentiveAmtController = TextEditingController();
  TextEditingController agingAmtController = TextEditingController();
  TextEditingController comboAmtController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    Product product = widget.product;
    productNameController.text = product.productName;
    incentiveAmtController.text = product.incentiveAmt.toString();
    agingAmtController.text = product.agingAmt.toString();
    comboAmtController.text = product.comboAmt.toString();

    super.initState();
  }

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
                        onTapOutside: (value) => _updateValues(),

                        validator: (value) {
                          if (value!.trim().isEmpty) {
                            return 'This field is required';
                          }
                          return null;
                        },
                        onTapAlwaysCalled: true,

                        controller: productNameController,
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
                        onTap: () {
                          incentiveAmtController.selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: incentiveAmtController.text.length,
                          );
                        },
                        onTapOutside: (value) => _updateValues(),

                        controller: incentiveAmtController,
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
                        focusNode: _focusNode,

                        keyboardType: TextInputType.number,
                        onTap: () {
                          comboAmtController.selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: comboAmtController.text.length,
                          );
                        },

                        onTapOutside: (value) => _updateValues(),

                        controller: comboAmtController,
                        decoration: InputDecoration(
                          isDense: true,
                          label: Text('Combo Amount'),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),

                    Expanded(
                      child: TextFormField(
                        onTap: () {
                          agingAmtController.selection = TextSelection(
                            baseOffset: 0,
                            extentOffset: agingAmtController.text.length,
                          );
                        },

                        keyboardType: TextInputType.number,
                        onTapOutside: (value) => _updateValues(),
                        controller: agingAmtController,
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
            onPressed: () {
              if (widget.isNewCategory) {
                context.read<NewCategoryBloc>().add(
                  DeleteProductFromNewCategory(widget.index),
                );
              } else {
                context.read<CategoryAndProductsBloc>().add(
                  OnDeleteProductFromEditEvent(widget.index),
                );
              }
            },

            icon: Icon(Icons.delete_outline, color: Colors.red),
          ),
        ),
      ],
    );
  }

  _updateValues() {
    final productName = productNameController.text.trim();
    final incentiveAmt =
        double.tryParse(incentiveAmtController.text.trim()) ?? 0;
    final comboAmt = double.tryParse(comboAmtController.text.trim()) ?? 0;
    final agingAmt = double.tryParse(agingAmtController.text.trim()) ?? 0;

    final product = Product(
      productName: productName,
      incentiveAmt: incentiveAmt,
      agingAmt: agingAmt,
      comboAmt: comboAmt,
    );
    if (widget.isNewCategory) {
      context.read<NewCategoryBloc>().add(
        UpdateProductInNewCategoryEvent(widget.index, product),
      );
    } else {
      context.read<CategoryAndProductsBloc>().add(
        UpdateProductEvent(widget.index, product),
      );
    }
  }
}
