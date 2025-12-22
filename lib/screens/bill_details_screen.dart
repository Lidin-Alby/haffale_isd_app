import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/view_invoice.dart';
import 'package:isd_application/user_info.dart';
import 'package:isd_application/widgets/bill_status_change_dialog.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class BillDetailsScreen extends StatefulWidget {
  const BillDetailsScreen({
    super.key,
    required this.bill,
    required this.dealer,
  });
  final MyUser dealer;
  final Bill bill;

  @override
  State<BillDetailsScreen> createState() => _BillDetailsScreenState();
}

class _BillDetailsScreenState extends State<BillDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sale Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (userRole != null && userRole == 'user' ||
                userRole == 'test-user')
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    height: 30,
                    child: OutlinedButton(
                      style: FilledButton.styleFrom(
                        // visualDensity: VisualDensity(horizontal: -4),
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        textStyle: TextStyle(fontSize: 12),
                      ),
                      onPressed:
                          () => showDialog(
                            context: context,
                            builder:
                                (context) => AlertDialog(
                                  content: Text(
                                    widget.bill.remarks!.isEmpty
                                        ? 'No remarks'
                                        : widget.bill.remarks.toString(),
                                  ),
                                ),
                          ),
                      child: Text('Remarks'),
                    ),
                  ),
                ),
              ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invoice ID:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(widget.bill.invoiceId, style: TextStyle(fontSize: 12)),
                  ],
                ),

                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Sold on: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          DateFormat('dd-MM-yy').format(widget.bill.soldDate),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Entry on: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          DateFormat(
                            'dd-MM-yy',
                          ).format(widget.bill.uploadDate!),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Table(
              border: TableBorder(horizontalInside: BorderSide()),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        'Item',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        'Qty',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      'Value',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Incentive',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Total',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                for (SoldProduct soldProduct in widget.bill.soldProducts)
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Text(soldProduct.productName),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),

                        child: Text(soldProduct.qty.toString()),
                      ),
                      Text(soldProduct.value.toString()),
                      Text(soldProduct.incentiveAmt.toString()),
                      Text(
                        (soldProduct.incentiveAmt * soldProduct.qty).toString(),
                      ),
                    ],
                  ),
              ],
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => ViewInvoice(
                                  invoiceUrl: widget.bill.invoiceUrl,
                                ),
                          ),
                        ),
                    child: Text('View Invoice'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            if (userRole != null && userRole == 'admin')
              Row(
                spacing: 6,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: SizedBox(
                      // width: 80,
                      height: 30,
                      child: FilledButton(
                        onPressed:
                            () => showDialog(
                              context: context,
                              builder:
                                  (context) => BillStatusChangeDialog(
                                    status: 1,
                                    bill: widget.bill,
                                    dealer: widget.dealer,
                                    onUpdate: (value) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        mySnackBar(
                                          context,
                                          message: 'Updated Successfully',
                                          isError: false,
                                        ),
                                      );
                                      setState(() {
                                        widget.bill.billStatus = 1;
                                      });
                                    },
                                  ),
                            ),
                        style: FilledButton.styleFrom(
                          // visualDensity: VisualDensity(horizontal: -4),
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          textStyle: TextStyle(fontSize: 12),
                          backgroundColor: Colors.green[600],
                        ),
                        child:
                            widget.bill.billStatus == 1
                                ? Row(
                                  spacing: 2,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Approved'),
                                    Icon(Icons.check_rounded),
                                  ],
                                )
                                : Text('Approve'),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 30,
                      child: FilledButton(
                        onPressed:
                            () => showDialog(
                              context: context,
                              builder:
                                  (context) => BillStatusChangeDialog(
                                    status: 0,
                                    bill: widget.bill,
                                    dealer: widget.dealer,
                                    onUpdate: (value) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        mySnackBar(
                                          context,
                                          message: value.toString(),
                                          isError: true,
                                        ),
                                      );
                                      setState(() {
                                        widget.bill.billStatus = 0;
                                      });
                                    },
                                  ),
                            ),
                        style: FilledButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          textStyle: TextStyle(fontSize: 12),

                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                        child:
                            widget.bill.billStatus == 0
                                ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Rejected'),
                                    Icon(Icons.check_rounded),
                                  ],
                                )
                                : Text('Reject'),
                      ),
                    ),
                  ),
                  if (widget.bill.billStatus != -1)
                    Expanded(
                      child: SizedBox(
                        height: 30,
                        child: OutlinedButton(
                          onPressed:
                              () => showDialog(
                                context: context,
                                builder:
                                    (context) => BillStatusChangeDialog(
                                      status: -1,
                                      bill: widget.bill,
                                      dealer: widget.dealer,
                                      onUpdate: (value) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          mySnackBar(
                                            context,
                                            message: 'Updated Successfully',
                                            isError: false,
                                          ),
                                        );

                                        setState(() {
                                          widget.bill.billStatus = -1;
                                        });
                                      },
                                    ),
                              ),
                          style: FilledButton.styleFrom(
                            padding: EdgeInsets.zero,
                            textStyle: TextStyle(fontSize: 12),
                          ),
                          child: Text('Revoke'),
                        ),
                      ),
                    ),
                ],
              ),
            SizedBox(height: 6),
            if (widget.bill.billStatus == 1)
              Text(
                'Approved by: ${widget.bill.approvedBy}',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
