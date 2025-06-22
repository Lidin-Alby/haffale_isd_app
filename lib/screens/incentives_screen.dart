import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/screens/add_incentive_dialog.dart';
import 'package:isd_application/screens/add_product_dialog.dart';
import 'package:isd_application/viewModel/incentive_view_model.dart';
import 'package:isd_application/widgets/product_controller_widget.dart';

class IncentivesScreen extends StatefulWidget {
  const IncentivesScreen({super.key});

  @override
  State<IncentivesScreen> createState() => _IncentivesScreenState();
}

class _IncentivesScreenState extends State<IncentivesScreen> {
  TextEditingController incentiveTitleController = TextEditingController();
  List<Map<String, TextEditingController>> productControllers = [];

  final IncentiveViewModel _incentiveViewModel = IncentiveViewModel();
  ValueNotifier<int?> edit = ValueNotifier(null);
  int newProduct = 0;

  saveIncentive(bool createNew) {
    _incentiveViewModel.addIncentive(
      Incentive(
        incentiveTitle:
            createNew
                ? '${incentiveTitleController.text.trim()}(1)'
                : incentiveTitleController.text.trim(),
        products:
            productControllers
                .map(
                  (e) => Product(
                    productName: e['productName']!.text.trim(),
                    incentiveAmt: double.parse(e['incentiveAmt']!.text.trim()),
                  ),
                )
                .toList(),
      ),
    );
  }

  @override
  void initState() {
    _incentiveViewModel.getAllIncentives();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Incentives'),
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                height: 35,
                width: 72,
                child: FilledButton.icon(
                  onPressed:
                      () => showDialog(
                        context: context,
                        builder:
                            (context) => AddIncentiveDialog(
                              incentiveViewModel: _incentiveViewModel,
                            ),
                      ),
                  icon: Icon(Icons.add),
                  label: Text('Add'),
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 0),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),
            ValueListenableBuilder(
              valueListenable: _incentiveViewModel.incentiveListenable,
              builder: (context, state, child) {
                if (state.status == IncentiveDataStatus.error) {
                  return Center(child: Text(state.error.toString()));
                }
                if (state.status == IncentiveDataStatus.success) {
                  List<Incentive> incentives = state.incentives;
                  if (incentives.isEmpty) {
                    return Center(child: Text('No incentives added'));
                  }
                  return ValueListenableBuilder(
                    valueListenable: edit,
                    builder: (context, selectedIndex, child) {
                      return Expanded(
                        child: ListView.builder(
                          itemCount: incentives.length,
                          itemBuilder: (context, index) {
                            bool isEditing = selectedIndex == index;
                            Incentive incentive = incentives[index];
                            if (isEditing) {
                              incentiveTitleController.text =
                                  incentive.incentiveTitle;

                              if (productControllers.isEmpty) {
                                productControllers =
                                    incentive.products.map((product) {
                                      return {
                                        'productName': TextEditingController(
                                          text: product.productName,
                                        ),
                                        'incentiveAmt': TextEditingController(
                                          text: product.incentiveAmt.toString(),
                                        ),
                                      };
                                    }).toList();
                              }
                            }

                            final GlobalKey<FormState> formKey =
                                GlobalKey<FormState>();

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
                                      key: formKey,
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
                                                      isEditing
                                                          ? TextFormField(
                                                            controller:
                                                                incentiveTitleController,
                                                            validator: (value) {
                                                              if (value!
                                                                  .trim()
                                                                  .isEmpty) {
                                                                return 'Field cannot be empty';
                                                              }
                                                              return null;
                                                            },

                                                            decoration:
                                                                InputDecoration(
                                                                  isDense: true,
                                                                  label: Text(
                                                                    'Incentive Title',
                                                                  ),
                                                                ),
                                                          )
                                                          : Text(
                                                            incentives[index]
                                                                .incentiveTitle
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                ),
                                              ),
                                              if (!isEditing)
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
                                                  for (Product p in incentive
                                                      .products
                                                      .take(2))
                                                    Text(
                                                      '${p.productName}:   ${p.incentiveAmt}',
                                                    ),
                                                if (isEditing)
                                                  for (Map product
                                                      in productControllers)
                                                    ProductControllerWidget(
                                                      validator: (value) {
                                                        if (value!
                                                            .trim()
                                                            .isEmpty) {
                                                          return 'Field cannot be empty';
                                                        }
                                                        // if()
                                                        return null;
                                                      },
                                                      product: product,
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
                                                        productControllers.add({
                                                          'productName':
                                                              TextEditingController(),
                                                          'incentiveAmt':
                                                              TextEditingController(),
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
                                                        child: FilledButton(
                                                          onPressed:
                                                              () => showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (
                                                                      context,
                                                                    ) => AlertDialog(
                                                                      content: Text(
                                                                        'Create as New?',
                                                                      ),
                                                                      actions: [
                                                                        OutlinedButton(
                                                                          onPressed: () {
                                                                            Navigator.pop(
                                                                              context,
                                                                            );
                                                                            saveIncentive(
                                                                              false,
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                            'No',
                                                                          ),
                                                                        ),
                                                                        FilledButton(
                                                                          onPressed: () {
                                                                            Navigator.pop(
                                                                              context,
                                                                            );
                                                                            saveIncentive(
                                                                              true,
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                            'Yes',
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                              ),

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
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else {
                  return CircularProgressIndicator();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
