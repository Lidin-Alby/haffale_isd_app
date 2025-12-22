import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/category_and_products.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:isd_application/widgets/item_widget.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class NewSoldEntryScreen extends StatefulWidget {
  const NewSoldEntryScreen({
    super.key,
    required this.user,
    required this.refresh,
  });
  final MyUser user;
  final VoidCallback refresh;

  @override
  State<NewSoldEntryScreen> createState() => _NewSoldEntryScreenState();
}

class _NewSoldEntryScreenState extends State<NewSoldEntryScreen> {
  late Future<List<CategoryAndProducts>> _getIncentive;
  DateTime? soldDate;

  TextEditingController dateController = TextEditingController();
  TextEditingController invoiceId = TextEditingController();
  final UserViewModel _userViewModel = UserViewModel();
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  List<SoldProduct> soldProducts = [];
  final List<GlobalKey> _itemKeys = [];

  XFile? invoice;
  late MyUser user;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool fileError = false;
  // bool productError = false;
  double? progress = -1;

  @override
  void initState() {
    user = widget.user;
    if (user.incentiveName != null) {
      _getIncentive = _categoryAndProductViewModel.getCategoriesAndProducts(
        user.incentiveName!,
      );
    } else {
      _getIncentive = Future.delayed(Duration(seconds: 1), () => []);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Entry'), forceMaterialTransparency: true),
      body: SingleChildScrollView(
        child: FutureBuilder<List<CategoryAndProducts>>(
          future: _getIncentive,
          builder: (
            context,
            AsyncSnapshot<List<CategoryAndProducts>> snapshot,
          ) {
            if (snapshot.hasData) {
              List<CategoryAndProducts> categoriesAndProducts =
                  snapshot.data ?? [];

              return Form(
                key: _formKey,
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'This field is required';
                          }
                          return null;
                        },
                        controller: invoiceId,
                        decoration: InputDecoration(labelText: 'Invoice ID'),
                      ),
                      SizedBox(height: 16),
                      Text('Products'),
                      SizedBox(height: 8),
                      for (int i = 0; i < _itemKeys.length; i++)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ItemWidget(
                              key: _itemKeys[i],
                              categoriesAndProducts: categoriesAndProducts,
                              onDelete: (key) {
                                setState(() {
                                  _itemKeys.remove(key);
                                });
                              },
                              onSelect: (
                                categoryName,
                                productName,
                                product,
                                incentiveType,
                                qty,
                                val,
                              ) {
                                if (qty > 0 && val > 0) {
                                  double amount = 0;

                                  if (incentiveType == IncentiveType.aging) {
                                    amount = product.agingAmt;
                                  } else if (incentiveType ==
                                      IncentiveType.combo) {
                                    amount = product.comboAmt;
                                  } else {
                                    amount = product.incentiveAmt;
                                  }
                                  if (i >= soldProducts.length) {
                                    soldProducts.add(
                                      SoldProduct(
                                        categoryName: categoryName,
                                        productName: productName,
                                        incentiveAmt: amount,

                                        qty: qty,
                                        value: val,
                                      ),
                                    );
                                  } else {
                                    setState(() {
                                      soldProducts[i] = SoldProduct(
                                        categoryName: categoryName,
                                        productName: productName,
                                        incentiveAmt: amount,

                                        qty: qty,
                                        value: val,
                                      );
                                    });
                                  }
                                }
                              },
                            ),
                            Text(
                              i < soldProducts.length
                                  ? 'Incentive: ${soldProducts[i].incentiveAmt}'
                                  : 'Incentive: N/A',
                            ),
                            SizedBox(height: 12),
                          ],
                        ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _itemKeys.add(GlobalKey());
                          });
                        },
                        icon: Icon((Icons.add_rounded)),
                      ),

                      SizedBox(height: 20),

                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'This field is required';
                          }
                          return null;
                        },
                        controller: dateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          isDense: true,
                          label: Text('Date'),
                        ),
                        onTap: () async {
                          DateTime? date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2022),
                            lastDate: DateTime.now(),
                          );
                          setState(() {
                            if (date != null) {
                              dateController.text = DateFormat(
                                'dd-MM-yyyy',
                              ).format(date);
                            }
                          });
                          soldDate = date;
                        },
                      ),
                      SizedBox(height: 20),
                      Text('Invoice:'),

                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(border: Border.all()),
                              child: Text(
                                invoice != null
                                    ? invoice!.name
                                    : 'No file selected',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ),
                          IconButton.filled(
                            onPressed: () async {
                              final result = await FilePicker.platform
                                  .pickFiles(
                                    type: FileType.custom,
                                    allowedExtensions: [
                                      'pdf',
                                      'jpg',
                                      'webp',
                                      'jpeg',
                                    ],
                                  );
                              setState(() {
                                invoice = result!.files.first.xFile;
                              });
                            },
                            icon: Icon(Icons.attach_file_rounded),
                          ),
                          IconButton.filled(
                            onPressed: () async {
                              final image = await ImagePicker().pickImage(
                                source: ImageSource.camera,
                              );
                              setState(() {
                                invoice = image;
                              });
                            },
                            icon: Icon(Icons.camera_alt_outlined),
                          ),
                        ],
                      ),
                      if (fileError)
                        Text(
                          'This field is required',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      SizedBox(height: 82),
                      Align(
                        alignment: Alignment.centerRight,
                        child:
                            progress == -1
                                ? FilledButton(
                                  onPressed: () async {
                                    if (invoice == null) {
                                      setState(() {
                                        fileError = true;
                                      });
                                    } else {
                                      fileError = false;
                                    }

                                    if (_formKey.currentState!.validate() &&
                                        !fileError) {
                                      setState(() {
                                        progress = null;
                                      });
                                      await _userViewModel.addNewEntry(
                                        user.uid,
                                        Bill(
                                          invoiceId: invoiceId.text.trim(),
                                          soldProducts: soldProducts,
                                          soldDate: soldDate!,
                                          isPaid: false,
                                        ),
                                        invoice!,
                                        uploadProgress: (value, {message}) {
                                          setState(() {
                                            progress = value;
                                            if (value == -1) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                mySnackBar(
                                                  context,
                                                  message: message.toString(),
                                                  isError: true,
                                                ),
                                              );
                                            }
                                            if (value == 100) {
                                              progress = -1;
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                mySnackBar(
                                                  context,
                                                  message:
                                                      'Uploaded Sucessfully',
                                                  isError: false,
                                                ),
                                              );
                                              widget.refresh();

                                              soldDate = null;
                                              dateController.clear();
                                              invoiceId.clear();
                                              _itemKeys.clear();
                                              invoice = null;
                                            }
                                          });
                                        },
                                      );
                                    }
                                  },
                                  child: Text('Upload'),
                                )
                                : CircularProgressIndicator(),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
