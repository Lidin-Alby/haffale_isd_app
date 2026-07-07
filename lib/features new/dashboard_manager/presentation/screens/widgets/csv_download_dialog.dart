import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/cubit/export_csv_cubit.dart';
import 'package:isd_application/shared/widgets/my_date_field.dart';
import 'package:permission_handler/permission_handler.dart';

class CsvDownloadDialog extends StatefulWidget {
  const CsvDownloadDialog({super.key, required this.teamId});
  final String teamId;

  @override
  State<CsvDownloadDialog> createState() => _CsvDownloadDialogState();
}

class _CsvDownloadDialogState extends State<CsvDownloadDialog> {
  DateTime? startDate;
  DateTime? endDate;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color(0xffF3F4F5),
              border: Border(bottom: BorderSide(color: Color(0xffC4C6D6))),
            ),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Download Report',
                  style: myFont.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              spacing: 24,
              children: [
                Text(
                  'Generate a CSV export of all agent activities and verification statuses for the selected period.',
                  style: myFont.copyWith(fontSize: 16),
                ),
                Column(
                  spacing: 16,
                  children: [
                    MyDateField(
                      label: 'Start Date',
                      onSelected: (date) {
                        setState(() {
                          startDate = date;
                        });
                      },
                    ),
                    MyDateField(
                      label: 'End Date',
                      onSelected: (date) {
                        setState(() {
                          endDate = date;
                        });
                      },
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xffF3F4F5),
                    border: Border.all(color: Color(0xffC4C6D6)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline),
                      Expanded(
                        child: Text(
                          'The report will be prepared in the background. Large date ranges may take up to 2 minutes to compile.',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(),

                BlocProvider.value(
                  value: sl<ExportCsvCubit>(),
                  child: BlocBuilder<ExportCsvCubit, ExportCsvState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          state.status == CsvStatus.processing
                              ? CircularProgressIndicator()
                              : SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  icon: Icon(Icons.file_download_outlined),
                                  onPressed:
                                      (startDate == null || endDate == null)
                                          ? null
                                          : () async {
                                            if (!kIsWeb && Platform.isAndroid) {
                                              var status =
                                                  await Permission
                                                      .manageExternalStorage
                                                      .request();

                                              if (!status.isGranted) {
                                                return;
                                              }
                                            }
                                            sl<ExportCsvCubit>().onCsvExport(
                                              widget.teamId,
                                              startDate!,
                                              endDate!,
                                            );
                                          },
                                  label: Text('Download'),
                                ),
                              ),
                          if (state.status == CsvStatus.error)
                            Text(state.error!),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
