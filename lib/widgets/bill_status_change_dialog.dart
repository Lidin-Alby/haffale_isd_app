import 'package:flutter/material.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/viewModel/user_view_model.dart';

class BillStatusChangeDialog extends StatefulWidget {
  const BillStatusChangeDialog({
    super.key,
    required this.status,
    required this.bill,
    required this.dealer,
    required this.onUpdate,
  });
  final MyUser dealer;
  final Bill bill;
  final int status; // 1=approve, 0=rejected , -1=revokde/nothing
  final Function(String? value) onUpdate;

  @override
  State<BillStatusChangeDialog> createState() => _BillStatusChangeDialogState();
}

class _BillStatusChangeDialogState extends State<BillStatusChangeDialog> {
  final UserViewModel _userViewModel = UserViewModel();
  TextEditingController remarks = TextEditingController();
  bool saving = false;

  confirmChange() async {
    setState(() {
      saving = true;
    });
    final res = await _userViewModel.changeBillStatus(
      widget.dealer.uid,
      widget.bill.invoiceId,
      widget.status,
      remarks.text.trim(),
    );
    setState(() {
      saving = false;
    });
    if (res == null) {
      if (mounted) {
        Navigator.pop(context);
        widget.onUpdate(null);
      }
    } else {
      if (mounted) {
        Navigator.pop(context);
        widget.onUpdate(res);
      }
    }
  }

  @override
  void initState() {
    remarks.text = widget.bill.billStatus == 0 ? widget.bill.remarks ?? '' : '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
        saving
            ? CircularProgressIndicator()
            : FilledButton(onPressed: confirmChange, child: Text('Confirm')),
      ],
    );
  }
}
