import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/viewModel/incentive_view_model.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class NewSoldEntryScreen extends StatefulWidget {
  const NewSoldEntryScreen({super.key, required this.user});
  final MyUser user;

  @override
  State<NewSoldEntryScreen> createState() => _NewSoldEntryScreenState();
}

class _NewSoldEntryScreenState extends State<NewSoldEntryScreen> {
  late Future<QuerySnapshot> _getIncentive;
  DateTime? soldDate;
  String? selectedProduct;
  TextEditingController productController = TextEditingController();

  TextEditingController dateController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  final IncentiveViewModel _incentiveViewModel = IncentiveViewModel();
  final UserViewModel _userViewModel = UserViewModel();
  XFile? invoice;
  late MyUser user;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool fileError = false;
  bool productError = false;
  double progress = -1;

  @override
  void initState() {
    user = widget.user;
    if (user.incentiveName != null) {
      _getIncentive = _incentiveViewModel.getSingleIncentive(
        user.incentiveName!,
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Entry')),
      body: FutureBuilder<QuerySnapshot>(
        future: _getIncentive,
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasData) {
            Incentive incentive = Incentive.fromJson(snapshot.data!.docs.first);
            Map<String, ProductDetails> products = incentive.products;

            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    DropdownMenu(
                      controller: productController,
                      enableSearch: true,
                      requestFocusOnTap: true,
                      errorText: productError ? 'select a product' : null,

                      label: Text('Product'),
                      enableFilter: true,
                      inputDecorationTheme: InputDecorationTheme(isDense: true),
                      dropdownMenuEntries:
                          incentive.products.keys
                              .map((e) => DropdownMenuEntry(value: e, label: e))
                              .toList(),
                      onSelected: (value) {
                        setState(() {
                          selectedProduct = value;
                        });
                      },
                    ),
                    SizedBox(height: 20),

                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This field is required';
                        }
                        return null;
                      },
                      controller: quantityController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: 'Quantity',
                      ),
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
                            final result = await FilePicker.platform.pickFiles(
                              // type: FileType.custom,
                              // allowedExtensions: ['pdf'],
                            );
                            invoice = result!.files.first.xFile;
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
                                onPressed: () {
                                  if (invoice == null) {
                                    setState(() {
                                      fileError = true;
                                    });
                                  } else {
                                    fileError = false;
                                  }
                                  if (selectedProduct == null) {
                                    setState(() {
                                      productError = true;
                                    });
                                  } else {
                                    productError = false;
                                  }
                                  if (_formKey.currentState!.validate() &&
                                      !fileError &&
                                      !productError) {
                                    _userViewModel.addNewEntry(
                                      user.uid,
                                      SoldProduct(
                                        incentiveAmt:
                                            products[selectedProduct]!
                                                .incentiveAmt,
                                        productName: selectedProduct!,
                                        soldDate: soldDate!,

                                        qty: int.parse(
                                          quantityController.text.trim(),
                                        ),
                                        isPaid: false,
                                      ),
                                      invoice!,
                                      uploadProgress: (value) {
                                        setState(() {
                                          progress = value;
                                          if (value == -1) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              mySnackBar(
                                                context,
                                                message: 'Something went wrong',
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
                                                message: 'Uploaded Sucessfully',
                                                isError: false,
                                              ),
                                            );
                                            selectedProduct = null;
                                            productController.clear();
                                            quantityController.clear();
                                            soldDate = null;
                                            dateController.clear();
                                            invoice = null;
                                          }
                                        });
                                      },
                                    );
                                  }
                                },
                                child: Text('Upload'),
                              )
                              : CircularProgressIndicator(
                                value: progress > 0 ? progress : null,
                              ),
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
    );
  }
}
