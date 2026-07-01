import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/category_bloc.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/new_category_dialog.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/products_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({required this.incentiveId, super.key});
  final String incentiveId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Categories')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Categories',
            //   style: myFont.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            // ),
            // Text('Manage product categories'),
            // SizedBox(height: 24),
            Expanded(
              child: Column(
                spacing: 16,
                children: [
                  MyTextField(
                    placeholder: 'Search Categories',
                    icon: Icon(Icons.search),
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
                            showDragHandle: true,
                            context: context,
                            builder:
                                (context) =>
                                    NewCategoryDialog(incentiveId: incentiveId),
                          ),
                      label: Text('Create new Category'),
                      icon: Icon(Icons.add_circle_outline),
                    ),
                  ),

                  Expanded(
                    child: BlocProvider.value(
                      value:
                          sl<CategoryBloc>()
                            ..add(FetchCategoryEvent(incentiveId: incentiveId)),
                      child: BlocBuilder<CategoryBloc, CategoryState>(
                        builder: (context, state) {
                          switch (state) {
                            case CategoryInitial():
                              return Center(child: Text('Not Fetched'));
                            case CategoryLoading():
                              return Center(child: CircularProgressIndicator());
                            case CategoryLoaded(:var categories):
                              if (categories.isEmpty) {
                                return Center(
                                  child: Text('No categories found'),
                                );
                              }
                              return ListView.builder(
                                itemCount: categories.length,
                                itemBuilder: (context, index) {
                                  final category = categories[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: 16.0,
                                    ),
                                    child: MyContainer(
                                      padding: 16,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                category.name,
                                                style: myFont.copyWith(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              IconButton(
                                                onPressed:
                                                    () => Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (
                                                              context,
                                                            ) => ProductsScreen(
                                                              categoryId:
                                                                  category.id,
                                                              incentiveId:
                                                                  incentiveId,
                                                            ),
                                                      ),
                                                    ),
                                                icon: Icon(
                                                  Icons.edit_outlined,
                                                  color:
                                                      Theme.of(
                                                        context,
                                                      ).colorScheme.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            category.productCount.toString(),
                                            style: myFont.copyWith(
                                              fontSize: 24,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.primary,
                                            ),
                                          ),
                                          Text('Products'),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );

                            case CategoryError(:var error):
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
