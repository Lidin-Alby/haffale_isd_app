import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/product_bloc.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/new_product_dialog.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/product_card.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({
    super.key,
    required this.incentiveId,
    required this.categoryId,
    required this.categoryName,
  });
  final String incentiveId;
  final String categoryId;
  final String categoryName;

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  ValueNotifier<String> searchQueryNotifier = ValueNotifier('');

  final ValueNotifier<int?> _selectedIndex = ValueNotifier(null);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.categoryName} Products')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Category > Products',
            //   style: myFont.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            // ),
            // Text('Manage incentive structures and products'),
            // SizedBox(height: 24),
            Expanded(
              child: Column(
                spacing: 24,

                children: [
                  MyTextField(
                    placeholder: 'Search Products',
                    icon: Icon(Icons.search),
                    onChanged: (value) {
                      searchQueryNotifier.value = value;
                    },
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        textStyle: myFont.copyWith(
                          inherit: true,
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      onPressed:
                          () => showModalBottomSheet(
                            isScrollControlled: true,
                            showDragHandle: true,
                            context: context,
                            builder:
                                (context) => NewProductDialog(
                                  incentiveId: widget.incentiveId,
                                  categoryId: widget.categoryId,
                                ),
                          ),
                      label: Text('Add new product'),
                      icon: Icon(Icons.add_circle_outline),
                    ),
                  ),
                  Expanded(
                    child: BlocProvider.value(
                      value:
                          sl<ProductBloc>()..add(
                            FetchProductsEvent(
                              categoryId: widget.categoryId,
                              incentiveId: widget.incentiveId,
                            ),
                          ),
                      child: BlocBuilder<ProductBloc, ProductState>(
                        builder: (context, state) {
                          switch (state) {
                            case ProductInitial():
                              return Text('Not Fetched');
                            case ProductLoading():
                              return Center(child: CircularProgressIndicator());
                            case ProductLoaded(:var products):
                              return ValueListenableBuilder(
                                valueListenable: searchQueryNotifier,
                                builder: (context, v, child) {
                                  final filtered =
                                      products
                                          .where(
                                            (element) => element.name
                                                .toLowerCase()
                                                .contains(v),
                                          )
                                          .toList();
                                  if (filtered.isEmpty) {
                                    return Center(
                                      child: Text('No products found'),
                                    );
                                  }

                                  return ListView.builder(
                                    itemCount: filtered.length,
                                    itemBuilder: (context, index) {
                                      final product = filtered[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 16.0,
                                        ),
                                        child: ValueListenableBuilder(
                                          valueListenable: _selectedIndex,
                                          builder: (context, value, child) {
                                            return ProductCard(
                                              key: ValueKey(product.id),
                                              isEdit:
                                                  _selectedIndex.value == index,
                                              categoryId: widget.categoryId,
                                              incentiveId: widget.incentiveId,
                                              product: product,
                                              onTap: () {
                                                if (value == index) {
                                                  _selectedIndex.value = null;
                                                } else {
                                                  _selectedIndex.value = index;
                                                }
                                              },
                                              onSave: () {
                                                _selectedIndex.value = null;
                                              },
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            case ProductLoadError(:var error):
                              return Center(child: Text(error!));
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
