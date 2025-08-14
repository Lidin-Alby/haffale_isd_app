import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/models/product_category.dart';
import 'package:isd_application/screens/add_category_and_product.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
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
  late Future<List<ProductCategory>> _categoriesAndProducts;

  Map<TextEditingController, Map<String, TextEditingController>>
  productControllers = {};
  // List<Map<String, TextEditingController>> productControllers = [];

  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  ValueNotifier<int?> edit = ValueNotifier(null);
  bool saving = false;

  saveCategory(GlobalKey<FormState>? formKey, String category) async {
    setState(() {
      saving = true;
    });
    if (formKey!.currentState!.validate()) {
      await _categoryAndProductViewModel.saveCategory(
        widget.incentive.incentiveTitle,
        ProductCategory(
          category: category,
          products: productControllers.map(
            (key, value) => MapEntry(
              key.text.trim(),
              ProductDetails(
                incentiveAmt: double.parse(value['incentiveAmt']!.text.trim()),
              ),
            ),
          ),
        ),
        true,
      );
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
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 6),
            FutureBuilder<List<ProductCategory>>(
              future: _categoriesAndProducts,
              builder: (
                context,
                AsyncSnapshot<List<ProductCategory>> snapshot,
              ) {
                if (snapshot.hasData) {
                  List<ProductCategory> categories = snapshot.data ?? [];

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
                            ProductCategory productCategory = categories[index];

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
                                      key: formKeys[productCategory.category],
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
                                                  child:
                                                  // isEditing
                                                  // ? TextFormField(
                                                  //   controller:
                                                  //       categoryController,
                                                  //   validator: (value) {
                                                  //     if (value!
                                                  //         .trim()
                                                  //         .isEmpty) {
                                                  //       return 'Field cannot be empty';
                                                  //     }
                                                  //     return null;
                                                  //   },
                                                  //   decoration:
                                                  //       InputDecoration(
                                                  //         isDense: true,
                                                  //         label: Text(
                                                  //           'Incentive Title',
                                                  //         ),
                                                  //       ),
                                                  // )
                                                  // :
                                                  Text(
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
                                                  for (var p in productCategory
                                                      .products
                                                      .keys
                                                      .take(2))
                                                    Text(
                                                      '$p:   ${productCategory.products[p]!.incentiveAmt}',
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
                                                                        formKeys[productCategory
                                                                            .category],
                                                                        productCategory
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

            // ValueListenableBuilder(
            //   valueListenable: _incentiveViewModel.incentiveListenable,
            //   builder: (context, state, child) {
            //     if (state.status == IncentiveDataStatus.error) {
            //       return Center(child: Text(state.error.toString()));
            //     }
            //     if (state.status == IncentiveDataStatus.success) {
            //       List<Incentive> incentives = state.incentives;
            //       if (incentives.isEmpty) {
            //         return Center(child: Text('No incentives added'));
            //       }
            //       for (var i in incentives) {
            //         formKeys.addAll({i.incentiveTitle: GlobalKey<FormState>()});
            //       }
            //       return ValueListenableBuilder(
            //         valueListenable: edit,
            //         builder: (context, selectedIndex, child) {
            //           return Expanded(
            //             child: ListView.builder(
            //               itemCount: incentives.length,
            //               itemBuilder: (context, index) {
            //                 bool isEditing = selectedIndex == index;
            //                 Incentive incentive = incentives[index];

            //                 if (isEditing) {
            //                   incentiveTitleController.text =
            //                       incentive.incentiveTitle;

            //                   if (productControllers.isEmpty) {
            //                     productControllers = incentives[selectedIndex!]
            //                         .products
            //                         .map(
            //                           (key, value) => MapEntry(
            //                             TextEditingController(text: key),
            //                             {
            //                               'incentiveAmt': TextEditingController(
            //                                 text: value.incentiveAmt.toString(),
            //                               ),
            //                             },
            //                           ),
            //                         );
            //                   }
            //                 }

            //                 return Padding(
            //                   padding: const EdgeInsets.symmetric(
            //                     vertical: 8.0,
            //                   ),
            //                   child: AnimatedContainer(
            //                     decoration: BoxDecoration(
            //                       borderRadius: BorderRadius.circular(12),
            //                     ),
            //                     duration: Duration(milliseconds: 300),

            //                     child: Material(
            //                       borderRadius:
            //                           isEditing
            //                               ? BorderRadius.circular(12)
            //                               : null,
            //                       color:
            //                           isEditing
            //                               ? Theme.of(
            //                                 context,
            //                               ).colorScheme.secondary
            //                               : null,
            //                       elevation: isEditing ? 4 : 0,
            //                       shape:
            //                           isEditing
            //                               ? null
            //                               : RoundedRectangleBorder(
            //                                 side: BorderSide(),
            //                                 borderRadius: BorderRadius.circular(
            //                                   12,
            //                                 ),
            //                               ),
            //                       child: Padding(
            //                         padding: const EdgeInsets.all(12),
            //                         child: Form(
            //                           key: formKeys[incentive.incentiveTitle],
            //                           child: Column(
            //                             crossAxisAlignment:
            //                                 CrossAxisAlignment.start,
            //                             children: [
            //                               Row(
            //                                 crossAxisAlignment:
            //                                     CrossAxisAlignment.start,
            //                                 mainAxisAlignment:
            //                                     MainAxisAlignment.spaceBetween,
            //                                 children: [
            //                                   Expanded(
            //                                     child: AnimatedSize(
            //                                       duration: Duration(
            //                                         milliseconds: 300,
            //                                       ),
            //                                       child:
            //                                           isEditing
            //                                               ? TextFormField(
            //                                                 controller:
            //                                                     incentiveTitleController,
            //                                                 validator: (value) {
            //                                                   if (value!
            //                                                       .trim()
            //                                                       .isEmpty) {
            //                                                     return 'Field cannot be empty';
            //                                                   }
            //                                                   return null;
            //                                                 },

            //                                                 decoration:
            //                                                     InputDecoration(
            //                                                       isDense: true,
            //                                                       label: Text(
            //                                                         'Incentive Title',
            //                                                       ),
            //                                                     ),
            //                                               )
            //                                               : Text(
            //                                                 incentives[index]
            //                                                     .incentiveTitle
            //                                                     .toString(),
            //                                                 style: TextStyle(
            //                                                   fontSize: 20,
            //                                                   fontWeight:
            //                                                       FontWeight
            //                                                           .w600,
            //                                                 ),
            //                                               ),
            //                                     ),
            //                                   ),
            //                                   if (selectedIndex == null)
            //                                     SizedBox(
            //                                       height: 35,
            //                                       width: 35,
            //                                       child: IconButton.outlined(
            //                                         onPressed: () {
            //                                           edit.value = index;
            //                                         },
            //                                         icon: Icon(
            //                                           Icons.edit_outlined,
            //                                         ),
            //                                         style: IconButton.styleFrom(
            //                                           padding: EdgeInsets.all(
            //                                             5,
            //                                           ),
            //                                         ),
            //                                       ),
            //                                     ),
            //                                 ],
            //                               ),
            //                               SizedBox(height: 4),

            //                               Padding(
            //                                 padding: const EdgeInsets.only(
            //                                   left: 40,
            //                                 ),
            //                                 child: Column(
            //                                   // mainAxisAlignment: MainAxisAlignment.end,
            //                                   crossAxisAlignment:
            //                                       CrossAxisAlignment.end,
            //                                   children: [
            //                                     if (!isEditing)
            //                                       for (var p in incentive
            //                                           .products
            //                                           .keys
            //                                           .take(2))
            //                                         Text(
            //                                           '$p:   ${incentive.products[p]!.incentiveAmt}',
            //                                         ),
            //                                     if (isEditing)
            //                                       for (var productName
            //                                           in productControllers
            //                                               .keys)
            //                                         ProductControllerWidget(
            //                                           productName: productName,
            //                                           validator: (value) {
            //                                             if (value!
            //                                                 .trim()
            //                                                 .isEmpty) {
            //                                               return 'Field cannot be empty';
            //                                             }
            //                                             // for (var i
            //                                             //     in productControllers) {
            //                                             //   if (value.trim() ==
            //                                             //       i['productName']!
            //                                             //           .text
            //                                             //           .trim()) {
            //                                             //     return 'product already exsists';
            //                                             //   }
            //                                             // }

            //                                             return null;
            //                                           },
            //                                           productDetails:
            //                                               productControllers[productName]!,
            //                                           onPressed: (product) {
            //                                             // setState(() {
            //                                             //   productControllers
            //                                             //       .remove(product);
            //                                             // });
            //                                           },
            //                                         ),
            //                                     if (isEditing)
            //                                       TextButton(
            //                                         onPressed: () {
            //                                           setState(() {
            //                                             productControllers.addAll({
            //                                               TextEditingController(): {
            //                                                 'incentiveAmt':
            //                                                     TextEditingController(),
            //                                               },
            //                                             });
            //                                           });
            //                                         },
            //                                         child: Icon(Icons.add),
            //                                       ),
            //                                     SizedBox(height: 6),
            //                                   ],
            //                                 ),
            //                               ),
            //                               AnimatedSize(
            //                                 duration: Duration(
            //                                   milliseconds: 300,
            //                                 ),
            //                                 // curve: Curves.easeInOut,
            //                                 child: Column(
            //                                   children: [
            //                                     if (isEditing)
            //                                       SizedBox(height: 20),
            //                                     if (isEditing)
            //                                       Row(
            //                                         spacing: 6,
            //                                         mainAxisAlignment:
            //                                             MainAxisAlignment.end,
            //                                         children: [
            //                                           SizedBox(
            //                                             height: 35,
            //                                             width: 72,
            //                                             child: OutlinedButton(
            //                                               onPressed: () {
            //                                                 edit.value = null;
            //                                                 productControllers =
            //                                                     {};
            //                                               },

            //                                               style: FilledButton.styleFrom(
            //                                                 padding:
            //                                                     EdgeInsets.symmetric(
            //                                                       horizontal: 0,
            //                                                     ),
            //                                               ),
            //                                               child: Text('Cancel'),
            //                                             ),
            //                                           ),
            //                                           SizedBox(
            //                                             height: 35,
            //                                             width: 72,
            //                                             child: FilledButton(
            //                                               onPressed:
            //                                                   () => checkDupliacte(
            //                                                     formKeys[incentive
            //                                                         .incentiveTitle],
            //                                                   ),

            //                                               style: FilledButton.styleFrom(
            //                                                 padding:
            //                                                     EdgeInsets.symmetric(
            //                                                       horizontal: 0,
            //                                                     ),
            //                                               ),
            //                                               child: Text('Save'),
            //                                             ),
            //                                           ),
            //                                         ],
            //                                       ),
            //                                   ],
            //                                 ),
            //                               ),
            //                             ],
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ),
            //                 );
            //               },
            //             ),
            //           );
            //         },
            //       );
            //     } else {
            //       return CircularProgressIndicator();
            //     }
            //   },
            // ),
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
