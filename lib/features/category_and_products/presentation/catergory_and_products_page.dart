import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/new_category_bloc.dart';
import 'package:isd_application/features/category_and_products/presentation/widgets/new_category_and_products_sheet.dart';
import 'package:isd_application/features/category_and_products/presentation/widgets/product_widget.dart';
import 'package:isd_application/models/category.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/product.dart';

class CatergoryAndProductsPage extends StatelessWidget {
  const CatergoryAndProductsPage({super.key, required this.incentive});
  final Incentive incentive;

  @override
  Widget build(BuildContext context) {
    context.read<CategoryAndProductsBloc>().add(
      FetchCategoryAndProductsEvent(incentive.incentiveTitle),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text('Categories and Products'),
        actions: [
          BlocConsumer<CategoryAndProductsBloc, CategoryAndProductsState>(
            listener: (context, state) {
              if (state.deleted) {
                Navigator.pop(context);
                context.read<CategoryAndProductsBloc>().add(OnResetEvent());
              }
            },
            builder: (context, state) {
              return state.editingIndex != null
                  ? IconButton(
                    onPressed:
                        () => showDialog(
                          context: context,
                          builder:
                              (context) => BlocBuilder<
                                CategoryAndProductsBloc,
                                CategoryAndProductsState
                              >(
                                builder: (context, state) {
                                  return AlertDialog(
                                    title: Text('Delete Permanently'),
                                    content: Text(
                                      'The selected category and products will be deleted.',
                                    ),
                                    actions: [
                                      OutlinedButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: Text('Cancel'),
                                      ),
                                      FilledButton(
                                        onPressed: () {
                                          context
                                              .read<CategoryAndProductsBloc>()
                                              .add(
                                                OnDeleteCategory(
                                                  incentive.incentiveTitle,
                                                ),
                                              );
                                        },
                                        child: Text('Delete'),
                                      ),
                                    ],
                                  );
                                },
                              ),
                        ),
                    icon: Icon(Icons.delete),
                  )
                  : SizedBox.shrink();
            },
          ),
        ],
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<CategoryAndProductsBloc, CategoryAndProductsState>(
          builder: (context, state) {
            if (state.loaded) {
              List<Category> categories = state.categories;
              if (categories.isEmpty) {
                return Center(child: Text('No categories added'));
              }
              return ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final categoryAndProductsBloc =
                      context.read<CategoryAndProductsBloc>();
                  bool isEditing = state.editingIndex == index;
                  List<Product> products = categories[index].products;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: AnimatedContainer(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      duration: Duration(milliseconds: 300),

                      child: Material(
                        borderRadius:
                            isEditing ? BorderRadius.circular(12) : null,
                        color:
                            isEditing
                                ? Theme.of(context).colorScheme.secondary
                                : null,
                        elevation: isEditing ? 4 : 0,
                        shape:
                            isEditing
                                ? null
                                : RoundedRectangleBorder(
                                  side: BorderSide(),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: AnimatedSize(
                                      duration: Duration(milliseconds: 300),
                                      child: Text(
                                        categories[index].categoryName,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (state.editingIndex == null)
                                    SizedBox(
                                      height: 35,
                                      width: 35,
                                      child: IconButton.outlined(
                                        onPressed: () {
                                          categoryAndProductsBloc.add(
                                            OnEditingEvent(index),
                                          );
                                        },
                                        icon: Icon(Icons.edit_outlined),
                                        style: IconButton.styleFrom(
                                          padding: EdgeInsets.all(5),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              SizedBox(height: 4),

                              Padding(
                                padding: const EdgeInsets.only(left: 40),
                                child: Column(
                                  // mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    if (!isEditing)
                                      for (Product product in products.take(2))
                                        Text(
                                          '${product.productName}:   ${product.incentiveAmt}',
                                        ),
                                    if (isEditing)
                                      for (int i = 0; i < products.length; i++)
                                        ProductWidget(
                                          key: ValueKey(products[i]),
                                          isNewCategory: false,
                                          product: products[i],
                                          index: i,
                                        ),
                                    if (isEditing)
                                      TextButton(
                                        onPressed: () {
                                          categoryAndProductsBloc.add(
                                            AddProductEvent(),
                                          );
                                        },
                                        child: Icon(Icons.add),
                                      ),
                                    SizedBox(height: 6),
                                  ],
                                ),
                              ),
                              AnimatedSize(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                child: Column(
                                  children: [
                                    if (isEditing) SizedBox(height: 20),
                                    if (isEditing)
                                      Row(
                                        spacing: 6,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          SizedBox(
                                            height: 35,
                                            width: 72,
                                            child: OutlinedButton(
                                              onPressed: () {
                                                categoryAndProductsBloc.add(
                                                  OnEditingEvent(null),
                                                );
                                              },

                                              style: FilledButton.styleFrom(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 0,
                                                ),
                                              ),
                                              child: Text('Cancel'),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 35,
                                            width: 72,
                                            child:
                                                state.saving
                                                    ? Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    )
                                                    : FilledButton(
                                                      onPressed: () {
                                                        categoryAndProductsBloc.add(
                                                          OnSaveCategoryAndProducts(
                                                            categories[index],
                                                            incentive
                                                                .incentiveTitle,
                                                          ),
                                                        );
                                                      },

                                                      style: FilledButton.styleFrom(
                                                        padding:
                                                            EdgeInsets.symmetric(
                                                              horizontal: 0,
                                                            ),
                                                      ),
                                                      child: Text('Save'),
                                                    ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
      floatingActionButton:
          BlocBuilder<CategoryAndProductsBloc, CategoryAndProductsState>(
            builder: (context, state) {
              final NewCategoryBloc newCategoryBloc =
                  context.read<NewCategoryBloc>();

              return state.editingIndex == null
                  ? FloatingActionButton(
                    onPressed:
                        () => showModalBottomSheet(
                          isScrollControlled: true,
                          useSafeArea: true,
                          context: context,
                          builder:
                              (context) => NewCategoryAndProductsSheet(
                                incentiveTitle: incentive.incentiveTitle,
                              ),
                        ).then((value) {
                          newCategoryBloc.add(ResetNewCategory());
                        }),
                    child: Icon(Icons.add_rounded),
                  )
                  : SizedBox.shrink();
            },
          ),
    );
  }
}
