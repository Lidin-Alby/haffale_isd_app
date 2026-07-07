import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/csv_structure.dart';

class CsvExporter {
  static const List<String> headers = [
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
  Future export(List<CsvStructure> data) async {
    final rows = [headers];
    for (final entry in data) {
      final user = entry.myUser;
      for (final bill in entry.bills) {
        for (final soldProduct in bill.soldProducts) {
          rows.add([
            DateFormat('dd-MM-yyyy').format(bill.soldDate),
            bill.invoiceId,
            user.employeeId,
            soldProduct.categoryName,
            soldProduct.productName,
            soldProduct.qty.toString(),
            soldProduct.value.toString(),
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
            bill.invoiceUrl.toString(),
          ]);
        }
      }
    }
    final csv = const ListToCsvConverter().convert(rows);
    final filename = 'users_data_${DateTime.now().millisecondsSinceEpoch}.csv';
    try {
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
        return path;
      }
      return null;
    } catch (e) {
      print(e.toString());
    }
  }
}
