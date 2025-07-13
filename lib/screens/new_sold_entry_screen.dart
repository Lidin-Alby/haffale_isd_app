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

class NewSoldEntryScreen extends StatefulWidget {
  const NewSoldEntryScreen({super.key, required this.user});
  final MyUser user;

  @override
  State<NewSoldEntryScreen> createState() => _NewSoldEntryScreenState();
}

class _NewSoldEntryScreenState extends State<NewSoldEntryScreen> {
  late Future<QuerySnapshot> _getIncentive;
  DateTime? soldDate;
  String? product;
  TextEditingController dateController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  final IncentiveViewModel _incentiveViewModel = IncentiveViewModel();
  final UserViewModel _userViewModel = UserViewModel();
  XFile? invoice;
  late MyUser user;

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

            return Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  DropdownMenu(
                    enableSearch: true,
                    requestFocusOnTap: true,

                    label: Text('Product'),
                    enableFilter: true,
                    inputDecorationTheme: InputDecorationTheme(isDense: true),
                    dropdownMenuEntries:
                        incentive.products.keys
                            .map((e) => DropdownMenuEntry(value: e, label: e))
                            .toList(),
                    onSelected: (value) {
                      setState(() {
                        product = value;
                      });
                    },
                  ),
                  SizedBox(height: 20),

                  TextField(
                    controller: quantityController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'Quantity',
                    ),
                  ),
                  SizedBox(height: 20),

                  TextField(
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
                  SizedBox(height: 82),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      onPressed: () {
                        _userViewModel.addNewEntry(
                          user.uid,
                          SoldProduct(
                            incentiveAmt: products[product]!.incentiveAmt,
                            productName: product!,
                            soldDate: soldDate!,
                            invoice: '',
                            qty: int.parse(quantityController.text.trim()),
                          ),
                          invoice!,
                        );
                      },
                      child: Text('Upload'),
                    ),
                  ),
                ],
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
