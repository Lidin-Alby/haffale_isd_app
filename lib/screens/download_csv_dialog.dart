import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:permission_handler/permission_handler.dart';

class DownloadCsvDialog extends StatefulWidget {
  const DownloadCsvDialog({super.key});

  @override
  State<DownloadCsvDialog> createState() => _DownloadCsvDialogState();
}

class _DownloadCsvDialogState extends State<DownloadCsvDialog> {
  DateTime? startDate;
  DateTime? endDate;
  bool downloading = false;
  final UserViewModel _userViewModel = UserViewModel();
  List<List<dynamic>> rows = [];
  List<String> headers = [
    'Date',
    'Invoice Id',
    'Employee Id',
    'Category',
    'Product',
    'Qty',
    'value',
    'Name',
    'Phone',
    'Shop',
    'City',
    'District',
    'State',
    'Bank Name',
    'IFSC',
    'Account No',
    'upi',
    'Email',
    'Invoice Url',
  ];

  @override
  void initState() {
    super.initState();
  }

  downloadCSV() async {
    if (!kIsWeb && Platform.isAndroid) {
      var status = await Permission.manageExternalStorage.request();

      if (!status.isGranted) {
        return;
      }
    }
    setState(() {
      downloading = true;
    });
    List<MyUser> myUsers = [];
    myUsers = await _userViewModel.getDataForCSV(startDate!, endDate!);

    rows.add(headers);
    for (MyUser user in myUsers) {
      for (Bill bill in user.bills ?? []) {
        for (SoldProduct soldProduct in bill.soldProducts) {
          rows.add([
            DateFormat('dd-MM-yyyy').format(bill.soldDate),
            bill.invoiceId,
            user.employeeId,
            soldProduct.categoryName,
            soldProduct.productName,
            soldProduct.qty,
            soldProduct.value,
            user.fullName,
            user.phoneNo,
            user.shopName,
            user.city,
            user.district,
            user.state,
            user.bankName,
            user.ifsc,
            user.accountNo,
            user.upi,
            user.email,
            bill.invoiceUrl,
          ]);
        }
      }
    }
    String csv = ListToCsvConverter().convert(rows);

    final String filename =
        'users_data_${DateTime.now().millisecondsSinceEpoch}.csv'; // Unique filename
    if (kIsWeb) {
      await FileSaver.instance.saveFile(
        name: filename,
        bytes: Uint8List.fromList(csv.codeUnits),
        fileExtension: 'csv',
        mimeType: MimeType.csv,
      );
    } else {
      final String path = '/storage/emulated/0/Download/$filename';

      final File file = File(path);
      await file.writeAsString(csv);
      setState(() {
        downloading = false;
      });
      return path;
    }
    setState(() {
      downloading = false;
    });

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Download Report', style: TextStyle(fontSize: 18)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('From:'),
                  ElevatedButton(
                    onPressed: () async {
                      var date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),

                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      setState(() {
                        startDate = date;
                      });
                    },
                    child: Text(
                      startDate == null
                          ? 'Select date'
                          : DateFormat('dd-MM-yy').format(startDate!),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('To:'),
                  ElevatedButton(
                    onPressed: () async {
                      var date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      setState(() {
                        endDate = date;
                      });
                    },
                    child: Text(
                      endDate == null
                          ? 'Select date'
                          : DateFormat('dd-MM-yy').format(endDate!),
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(width: 20),

          // DropdownButton(
          //   value: selectedMonth,
          //   items: [
          //     for (int i = 1; i <= 12; i++)
          //       DropdownMenuItem(
          //         value: i,
          //         child: Text(DateFormat('MMMM').format(DateTime(2000, i))),
          //       ),
          //   ],
          //   onChanged: (value) {
          //     setState(() {
          //       selectedMonth = value!;
          //     });
          //   },
          // ),
        ],
      ),
      actions: [
        if (downloading) CircularProgressIndicator(),
        if (!downloading)
          OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
        if (!downloading)
          FilledButton(
            onPressed:
                (startDate == null || endDate == null) ? null : downloadCSV,
            child: Text('Download'),
          ),
      ],
    );
  }
}
