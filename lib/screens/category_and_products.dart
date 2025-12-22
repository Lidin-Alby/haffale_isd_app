import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/productDetails.dart';
import 'package:isd_application/models/category_and_products.dart';
import 'package:isd_application/screens/add_category_and_product.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';
import 'package:isd_application/widgets/product_controller_widget.dart';

class CategoryAndProductsScreen extends StatefulWidget {
  const CategoryAndProductsScreen({super.key, required this.incentive});
  final Incentive incentive;

  @override
  State<CategoryAndProductsScreen> createState() =>
      _CategoryAndProductsScreenState();
}

class _CategoryAndProductsScreenState extends State<CategoryAndProductsScreen> {
  final Map<String, GlobalKey<FormState>> formKeys = {};
  late Future<List<CategoryAndProducts>> _categoriesAndProducts;

  Map<TextEditingController, Map<String, TextEditingController>>
  productControllers = {};
  // List<Map<String, TextEditingController>> productControllers = [];

  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  ValueNotifier<int?> edit = ValueNotifier(null);
  String? category;
  bool saving = false;

  saveCategory(GlobalKey<FormState>? formKey, String category) async {
    setState(() {
      saving = true;
    });
    if (formKey!.currentState!.validate()) {
      await _categoryAndProductViewModel
          .saveCategory(widget.incentive.incentiveTitle, [
            CategoryAndProducts(
              category: category,
              products: productControllers.map(
                (key, value) => MapEntry(
                  key.text.trim(),
                  ProductDetails(
                    incentiveAmt: double.parse(
                      value['incentiveAmt']!.text.trim(),
                    ),
                    comboAmt: double.parse(value['comboAmt']!.text.trim()),
                    agingAmt: double.parse(value['agingAmt']!.text.trim()),
                  ),
                ),
              ),
            ),
          ], true);
    }
    saving = false;
    setState(() {
      _categoriesAndProducts = _categoryAndProductViewModel
          .getCategoriesAndProducts(widget.incentive.incentiveTitle);
    });
    edit.value = null;
  }

  @override
  void initState() {
    _categoriesAndProducts = _categoryAndProductViewModel
        .getCategoriesAndProducts(widget.incentive.incentiveTitle);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Categories and Products'),
        actions: [
          ValueListenableBuilder(
            valueListenable: edit,
            builder: (context, value, child) {
              return edit.value != null
                  ? IconButton(
                    onPressed:
                        () => showDialog(
                          context: context,
                          builder:
                              (context) => AlertDialog(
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
                                    onPressed: () async {
                                      try {
                                        await _categoryAndProductViewModel
                                            .deleteCategory(
                                              widget.incentive.incentiveTitle,
                                              category!,
                                            );

                                        setState(() {
                                          _categoriesAndProducts =
                                              _categoryAndProductViewModel
                                                  .getCategoriesAndProducts(
                                                    widget
                                                        .incentive
                                                        .incentiveTitle,
                                                  );
                                        });
                                        edit.value = null;
                                        Navigator.pop(context);
                                      } catch (e) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          mySnackBar(
                                            context,
                                            message: e.toString(),
                                            isError: true,
                                          ),
                                        );
                                      }
                                    },
                                    child: Text('Delete'),
                                  ),
                                ],
                              ),
                        ),
                    icon: Icon(Icons.delete),
                  )
                  : SizedBox();
            },
          ),
        ],
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 6),
            FutureBuilder<List<CategoryAndProducts>>(
              future: _categoriesAndProducts,
              builder: (
                context,
                AsyncSnapshot<List<CategoryAndProducts>> snapshot,
              ) {
                if (snapshot.hasData) {
                  List<CategoryAndProducts> categories = snapshot.data ?? [];

                  if (categories.isEmpty) {
                    return Expanded(
                      child: Center(child: Text('No categories added')),
                    );
                  }
                  for (var i in categories) {
                    formKeys.addAll({i.category: GlobalKey<FormState>()});
                  }
                  return ValueListenableBuilder(
                    valueListenable: edit,
                    builder: (context, selectedIndex, child) {
                      return Expanded(
                        child: ListView.builder(
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            bool isEditing = selectedIndex == index;
                            CategoryAndProducts categoryAndProducts =
                                categories[index];

                            if (isEditing) {
                              if (productControllers.isEmpty) {
                                productControllers = categories[selectedIndex!]
                                    .products
                                    .map(
                                      (key, value) => MapEntry(
                                        TextEditingController(text: key),
                                        {
                                          'incentiveAmt': TextEditingController(
                                            text: value.incentiveAmt.toString(),
                                          ),
                                          'comboAmt': TextEditingController(
                                            text: value.comboAmt.toString(),
                                          ),
                                          'agingAmt': TextEditingController(
                                            text: value.agingAmt.toString(),
                                          ),
                                        },
                                      ),
                                    );
                              }
                            }

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: AnimatedContainer(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                duration: Duration(milliseconds: 300),

                                child: Material(
                                  borderRadius:
                                      isEditing
                                          ? BorderRadius.circular(12)
                                          : null,
                                  color:
                                      isEditing
                                          ? Theme.of(
                                            context,
                                          ).colorScheme.secondary
                                          : null,
                                  elevation: isEditing ? 4 : 0,
                                  shape:
                                      isEditing
                                          ? null
                                          : RoundedRectangleBorder(
                                            side: BorderSide(),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Form(
                                      key:
                                          formKeys[categoryAndProducts
                                              .category],
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: AnimatedSize(
                                                  duration: Duration(
                                                    milliseconds: 300,
                                                  ),
                                                  child: Text(
                                                    categories[index].category
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              if (selectedIndex == null)
                                                SizedBox(
                                                  height: 35,
                                                  width: 35,
                                                  child: IconButton.outlined(
                                                    onPressed: () {
                                                      edit.value = index;
                                                      category =
                                                          categories[index]
                                                              .category;
                                                    },
                                                    icon: Icon(
                                                      Icons.edit_outlined,
                                                    ),
                                                    style: IconButton.styleFrom(
                                                      padding: EdgeInsets.all(
                                                        5,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          SizedBox(height: 4),

                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 40,
                                            ),
                                            child: Column(
                                              // mainAxisAlignment: MainAxisAlignment.end,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                if (!isEditing)
                                                  for (var p
                                                      in categoryAndProducts
                                                          .products
                                                          .keys
                                                          .take(2))
                                                    Text(
                                                      '$p:   ${categoryAndProducts.products[p]!.incentiveAmt}',
                                                    ),
                                                if (isEditing)
                                                  for (var productName
                                                      in productControllers
                                                          .keys)
                                                    ProductControllerWidget(
                                                      productName: productName,
                                                      validator: (value) {
                                                        if (value!
                                                            .trim()
                                                            .isEmpty) {
                                                          return 'Field cannot be empty';
                                                        }
                                                        // for (var i
                                                        //     in productControllers) {
                                                        //   if (value.trim() ==
                                                        //       i['productName']!
                                                        //           .text
                                                        //           .trim()) {
                                                        //     return 'product already exsists';
                                                        //   }
                                                        // }

                                                        return null;
                                                      },
                                                      productDetails:
                                                          productControllers[productName]!,
                                                      onPressed: (product) {
                                                        setState(() {
                                                          productControllers
                                                              .remove(product);
                                                        });
                                                      },
                                                    ),
                                                if (isEditing)
                                                  TextButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        productControllers.addAll({
                                                          TextEditingController(): {
                                                            'incentiveAmt':
                                                                TextEditingController(),
                                                            'comboAmt':
                                                                TextEditingController(),
                                                            'agingAmt':
                                                                TextEditingController(),
                                                          },
                                                        });
                                                      });
                                                    },
                                                    child: Icon(Icons.add),
                                                  ),
                                                SizedBox(height: 6),
                                              ],
                                            ),
                                          ),
                                          AnimatedSize(
                                            duration: Duration(
                                              milliseconds: 300,
                                            ),
                                            // curve: Curves.easeInOut,
                                            child: Column(
                                              children: [
                                                if (isEditing)
                                                  SizedBox(height: 20),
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
                                                            edit.value = null;
                                                            productControllers =
                                                                {};
                                                          },

                                                          style: FilledButton.styleFrom(
                                                            padding:
                                                                EdgeInsets.symmetric(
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
                                                            saving
                                                                ? Center(
                                                                  child:
                                                                      CircularProgressIndicator(),
                                                                )
                                                                : FilledButton(
                                                                  onPressed:
                                                                      () => saveCategory(
                                                                        formKeys[categoryAndProducts
                                                                            .category],
                                                                        categoryAndProducts
                                                                            .category,
                                                                      ),

                                                                  style: FilledButton.styleFrom(
                                                                    padding:
                                                                        EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              0,
                                                                        ),
                                                                  ),
                                                                  child: Text(
                                                                    'Save',
                                                                  ),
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
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox(
                    height: 50,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
            () => showModalBottomSheet(
              isScrollControlled: true,
              useSafeArea: true,
              context: context,
              builder:
                  (context) =>
                      AddCategoryAndProduct(incentive: widget.incentive),
            ).then((value) {
              if (value == true) {
                setState(() {
                  _categoriesAndProducts = _categoryAndProductViewModel
                      .getCategoriesAndProducts(
                        widget.incentive.incentiveTitle,
                      );
                });
              }
            }),
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
