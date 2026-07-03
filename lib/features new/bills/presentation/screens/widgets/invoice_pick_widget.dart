import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:printing/printing.dart';

class InvoicePickWidget extends StatefulWidget {
  const InvoicePickWidget({super.key, required this.onDone});
  final Function(XFile? file) onDone;

  @override
  State<InvoicePickWidget> createState() => _InvoicePickWidgetState();
}

class _InvoicePickWidgetState extends State<InvoicePickWidget> {
  final ValueNotifier<XFile?> invoiceNotifier = ValueNotifier(null);
  Future<Uint8List?> rasturePdf(Uint8List pdfbytes) async {
    await for (final page in Printing.raster(pdfbytes, pages: [0], dpi: 100)) {
      return page.toPng();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Column(
        spacing: 24,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Receipt', style: myFont.copyWith(fontWeight: FontWeight.w600)),
          Container(
            clipBehavior: Clip.antiAlias,
            // padding: EdgeInsets.symmetric(horizontal: 48),
            width: double.infinity,

            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Color(0xffC7C8C8),
            ),
            child: ValueListenableBuilder(
              valueListenable: invoiceNotifier,
              builder: (context, value, child) {
                if (value != null) {
                  return FutureBuilder(
                    future: value.readAsBytes(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final data = snapshot.data;
                        if (value.name.toLowerCase().endsWith('.pdf')) {
                          return FutureBuilder(
                            future: rasturePdf(data!),
                            builder:
                                (context, pdfSnap) =>
                                    pdfSnap.hasData
                                        ? Image.memory(pdfSnap.data!)
                                        : Center(
                                          child: CircularProgressIndicator(),
                                        ),
                          );
                        } else {
                          return Image.memory(
                            snapshot.data!,
                            fit: BoxFit.cover,
                          );
                        }
                      }
                      return Center(child: CircularProgressIndicator());
                    },
                  );
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48.0),
                  child: Column(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.receipt, color: Color(0xff737686), size: 32),
                      Text(
                        textAlign: TextAlign.center,
                        'Capture or upload your receipt for verification',
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            spacing: 16,
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    final image = await ImagePicker().pickImage(
                      source: ImageSource.camera,
                    );
                    invoiceNotifier.value = image;
                    widget.onDone(image);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Column(
                      spacing: 8,
                      children: [Icon(Icons.camera_alt), Text('Take Picture')],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['pdf', 'jpg', 'webp', 'jpeg'],
                    );

                    invoiceNotifier.value = result?.files.first.xFile;
                    widget.onDone(invoiceNotifier.value);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Column(
                      spacing: 8,
                      children: [
                        Icon(Icons.cloud_upload_rounded),
                        Text('Pick File'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
