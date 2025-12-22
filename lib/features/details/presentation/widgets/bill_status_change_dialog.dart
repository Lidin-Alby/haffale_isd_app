import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';

class BillStatusChangeDialog extends StatefulWidget {
  const BillStatusChangeDialog({
    super.key,
    required this.bill,
    required this.status,
    required this.myUser,
  });
  final Bill bill;
  final int status;
  final MyUser myUser;

  @override
  State<BillStatusChangeDialog> createState() => _BillStatusChangeDialogState();
}

class _BillStatusChangeDialogState extends State<BillStatusChangeDialog> {
  TextEditingController remarks = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserDetailsBloc, UserDetailsState>(
      builder: (context, state) {
        return AlertDialog(
          title: Text('Status Change'),
          content:
              widget.status == 0
                  ? Column(
                    spacing: 2,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Remarks',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      TextField(
                        controller: remarks,
                        maxLines: null,
                        minLines: 3,
                        decoration: InputDecoration(
                          hint: Text(
                            'Tell why rejected',
                            style: TextStyle(fontSize: 12),
                          ),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ],
                  )
                  : Text('Are you sure you want to perform this action?'),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            state.billStatusChanging
                ? CircularProgressIndicator()
                : FilledButton(
                  onPressed:
                      () => context.read<UserDetailsBloc>().add(
                        BillStatusChangeEvent(
                          bill: widget.bill,
                          myUser: widget.myUser,
                          billStatus: widget.status,
                          remarks: remarks.text.trim(),
                        ),
                      ),
                  child: Text('Confirm'),
                ),
          ],
        );
      },
    );
  }
}
