import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';

class DownloadCsvDialog extends StatelessWidget {
  const DownloadCsvDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final adminDashboardBloc = context.read<AdminDashboardBloc>();
    return BlocBuilder<AdminDashboardBloc, AdminDashboradState>(
      builder: (contex, state) {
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
                          if (date != null) {
                            adminDashboardBloc.add(
                              OnDateSelectEvent(date, true),
                            );
                          }
                        },
                        child: Text(
                          state.startDate == null
                              ? 'Select date'
                              : DateFormat('dd-MM-yy').format(state.startDate!),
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
                          if (date != null) {
                            adminDashboardBloc.add(
                              OnDateSelectEvent(date, false),
                            );
                          }
                        },
                        child: Text(
                          state.endDate == null
                              ? 'Select date'
                              : DateFormat('dd-MM-yy').format(state.endDate!),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(width: 20),
            ],
          ),
          actions: [
            if (state.downloading) CircularProgressIndicator(),
            if (!state.downloading)
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
            if (!state.downloading)
              FilledButton(
                onPressed:
                    (state.startDate == null || state.endDate == null)
                        ? null
                        : () => adminDashboardBloc.add(
                          DownloadCSVEvent(state.startDate!, state.endDate!),
                        ),
                child: Text('Download'),
              ),
          ],
        );
      },
    );
  }
}
