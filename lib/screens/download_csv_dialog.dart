import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:csv/csv.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class DownloadCsvDialog extends StatefulWidget {
  const DownloadCsvDialog({super.key});

  @override
  State<DownloadCsvDialog> createState() => _DownloadCsvDialogState();
}

class _DownloadCsvDialogState extends State<DownloadCsvDialog> {
  late int selectedMonth;
  List<List<dynamic>> rows = [];
  List<String> headers = ['Name', 'Email'];

  @override
  void initState() {
    selectedMonth = DateTime.now().month;
    super.initState();
  }

  downloadCSV() async {
    if (Platform.isAndroid) {
      var status = await Permission.manageExternalStorage.request();

      print(status);
      if (!status.isGranted) {
        print("Permission denied to access storage.");
        return;
      }
    }

    rows.add(headers);
    rows.add(['Lidin', 'lidinalby@gmail.com']);
    String csv = ListToCsvConverter().convert(rows);

    final directory = await getExternalStorageDirectories(
      type: StorageDirectory.downloads,
    );
    print(directory);

    final String filename =
        'users_data_${DateTime.now().millisecondsSinceEpoch}.txt'; // Unique filename
    final String path = '/storage/emulated/0/Download/$filename';

    // 5. Create and write to the file
    final File file = File(path);
    await file.writeAsString(csv);

    print("CSV file saved to: $path");
    // FileSaver.instance.saveFile(name: filename, file: file);

    // Optionally provide a user message that the download is complete
    // e.g., using a SnackBar in your UI
    // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('CSV file downloaded! Check your file manager.')));

    return path;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Download Report', style: TextStyle(fontSize: 18)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButton(
            value: selectedMonth,
            items: [
              for (int i = 1; i <= 12; i++)
                DropdownMenuItem(
                  value: i,
                  child: Text(DateFormat('MMMM').format(DateTime(2000, i))),
                ),
            ],
            onChanged: (value) {
              setState(() {
                selectedMonth = value!;
              });
            },
          ),
        ],
      ),
      actions: [
        OutlinedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            downloadCSV();
          },
          child: Text('Download'),
        ),
      ],
    );
  }
}
