import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';
import 'package:isd_application/features%20new/bills/domain/enums/incentive_type.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/product_bloc.dart';
import 'package:isd_application/shared/widgets/my_dropdown_field.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class SoldProductContainer extends StatefulWidget {
  const SoldProductContainer({
    super.key,
    required this.onChanged,
    required this.categories,
    required this.incentiveId,
    required this.onDelete,
    required this.index,
    required this.initialProduct,
  });
  final String incentiveId;
  final List<Category> categories;
  final SoldProduct initialProduct;

  final Function(SoldProduct soldProduct) onChanged;
  final Function(int index) onDelete;
  final int? index;

  @override
  State<SoldProductContainer> createState() => _SoldProductContainerState();
}

class _SoldProductContainerState extends State<SoldProductContainer> {
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController valueController = TextEditingController();
  final ValueNotifier<IncentiveType> incentiveTypeNotifier = ValueNotifier(
    IncentiveType.defaultAmt,
  );
  late SoldProduct soldProduct;
  late Product product;
  late final ProductBloc bloc;
  @override
  void initState() {
    soldProduct = widget.initialProduct;
    bloc = sl<ProductBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
        borderRadius: BorderRadius.circular(8),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 6, color: Theme.of(context).primaryColor),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 0, 24),
                child: BlocProvider.value(
                  value: bloc,
                  child: Builder(
                    builder: (context) {
                      return Column(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: IconButton(
                              color: Colors.red[800],
                              onPressed:
                                  widget.index == null
                                      ? null
                                      : () {
                                        widget.onDelete(widget.index!);
                                      },
                              icon: Icon(Icons.delete_outline),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 24),
                            child: Column(
                              spacing: 24,
                              children: [
                                MyDropdownField(
                                  label: 'Category',
                                  dropdownEntries:
                                      widget.categories
                                          .map(
                                            (e) => DropdownMenuEntry(
                                              value: e,
                                              label: e.name,
                                            ),
                                          )
                                          .toList(),
                                  onSelected: (value) {
                                    context.read<ProductBloc>().add(
                                      FetchProductsEvent(
                                        categoryId: value!.id,
                                        incentiveId: widget.incentiveId,
                                      ),
                                    );
                                    soldProduct = soldProduct.copyWith(
                                      categoryName: value.name,
                                      productName: '',
                                    );
                                    widget.onChanged(soldProduct);
                                  },
                                ),
                                BlocConsumer<ProductBloc, ProductState>(
                                  listener: (context, state) {},
                                  builder: (context, state) {
                                    List<Product> products = [];
                                    if (state is ProductLoaded) {
                                      products = state.products;
                                    }

                                    return MyDropdownField(
                                      enable: products.isNotEmpty,
                                      label: 'Product',
                                      dropdownEntries:
                                          products
                                              .map(
                                                (e) => DropdownMenuEntry(
                                                  value: e,
                                                  label: e.name,
                                                ),
                                              )
                                              .toList(),
                                      onSelected: (value) {
                                        soldProduct = soldProduct.copyWith(
                                          incentiveAmt: value!.defaultAmt,
                                          productName: value.name,
                                        );

                                        widget.onChanged(soldProduct);
                                      },
                                    );
                                  },
                                ),
                                ValueListenableBuilder(
                                  valueListenable: incentiveTypeNotifier,
                                  builder: (context, incentiveType, child) {
                                    return Row(
                                      children: [
                                        Transform.scale(
                                          scale: 1.4,
                                          child: Checkbox(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            visualDensity: VisualDensity(
                                              horizontal: -4,
                                            ),
                                            value:
                                                IncentiveType.aging ==
                                                incentiveType,
                                            onChanged: (value) {
                                              if (value == null || !value) {
                                                incentiveTypeNotifier.value =
                                                    IncentiveType.defaultAmt;
                                              } else {
                                                incentiveTypeNotifier.value =
                                                    IncentiveType.aging;
                                              }
                                              soldProduct = soldProduct
                                                  .copyWith(
                                                    incentiveAmt:
                                                        incentiveType ==
                                                                IncentiveType
                                                                    .aging
                                                            ? product.agingAmt
                                                            : product
                                                                .defaultAmt,
                                                    incentiveType:
                                                        incentiveType,
                                                  );
                                              widget.onChanged(soldProduct);
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Text(
                                          'Aging',
                                          style: myFont.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(width: 32),
                                        Transform.scale(
                                          scale: 1.4,
                                          child: Checkbox(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            visualDensity: VisualDensity(
                                              horizontal: -4,
                                            ),
                                            value:
                                                IncentiveType.combo ==
                                                incentiveType,
                                            onChanged: (value) {
                                              if (value == null || !value) {
                                                incentiveTypeNotifier.value =
                                                    IncentiveType.defaultAmt;
                                              } else {
                                                incentiveTypeNotifier.value =
                                                    IncentiveType.combo;
                                              }
                                              soldProduct = soldProduct
                                                  .copyWith(
                                                    incentiveAmt:
                                                        incentiveType ==
                                                                IncentiveType
                                                                    .combo
                                                            ? product.comboAmt
                                                            : product
                                                                .defaultAmt,
                                                    incentiveType:
                                                        incentiveType,
                                                  );
                                              widget.onChanged(soldProduct);
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Text(
                                          'Combo',
                                          style: myFont.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                Row(
                                  spacing: 16,
                                  children: [
                                    Expanded(
                                      child: MyTextField(
                                        controller: qtyController,
                                        label: 'Quantity',
                                        placeholder: '0',
                                        onChanged: (value) {
                                          final qty = int.tryParse(value) ?? 0;
                                          soldProduct = soldProduct.copyWith(
                                            qty: qty,
                                          );
                                          widget.onChanged(soldProduct);
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      child: MyTextField(
                                        controller: valueController,
                                        label: 'Value',
                                        placeholder: '₹',
                                        onChanged: (value) {
                                          final val =
                                              double.tryParse(value) ?? 0;
                                          soldProduct = soldProduct.copyWith(
                                            value: val,
                                          );
                                          widget.onChanged(soldProduct);
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
