import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/features/details/presentation/widgets/bill_status_change_dialog.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/view_invoice.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class BillDetails extends StatelessWidget {
  const BillDetails({super.key, required this.bi, this.myUser});
  final Bill bi;
  final MyUser? myUser;

  @override
  Widget build(BuildContext context) {
    final authBlocState = context.read<AuthBloc>().state;
    String? userRole = authBlocState.userRole;

    return Scaffold(
      appBar: AppBar(title: Text('Sale Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<UserDetailsBloc, UserDetailsState>(
          listener: (context, state) {
            if (state.billStatusChangeSuccess) {
              Navigator.pop(context);
            }
            if (state.billStatusChangeError != null) {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                mySnackBar(
                  context,
                  message: state.billStatusChangeError.toString(),
                  isError: true,
                ),
              );
            }
          },
          builder: (context, state) {
            Bill bill = bi;
            // print(state.bills);
            // Bill bill = state.bills.firstWhere(
            //   (b) => b.invoiceId == bi.invoiceId,
            // );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (userRole != null &&
                    (userRole == 'user' || userRole == 'test-user'))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6.0),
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
                                    (context) => Dialog(
                                      child:
                                          bill.remarks!.isEmpty
                                              ? Padding(
                                                padding: const EdgeInsets.all(
                                                  20,
                                                ),
                                                child: Text(
                                                  'No remarks',
                                                  textAlign: TextAlign.center,
                                                ),
                                              )
                                              : Container(
                                                margin: EdgeInsets.all(26),
                                                padding: EdgeInsets.all(12),
                                                height: 150,
                                                decoration: BoxDecoration(
                                                  color: Colors.red[50],
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  border: Border.all(
                                                    color: Colors.red.shade700,
                                                    width: 1.5,
                                                  ),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      'Remarks:',
                                                      style: TextStyle(
                                                        color: Colors.red[800],
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    SizedBox(height: 3),
                                                    Text(
                                                      bill.remarks.toString(),
                                                      style: TextStyle(
                                                        color: Colors.red[800],
                                                      ),
                                                    ),
                                                  ],
                                                ),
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
                        Text(bill.invoiceId, style: TextStyle(fontSize: 12)),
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
                            Text(DateFormat('dd-MM-yy').format(bill.soldDate)),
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
                              ).format(bill.uploadDate ?? DateTime.now()),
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

                    for (SoldProduct soldProduct in bill.soldProducts)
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
                            (soldProduct.incentiveAmt * soldProduct.qty)
                                .toString(),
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
                                      invoiceUrl: bill.invoiceUrl,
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
                                        bill: bill,
                                        myUser: myUser!,
                                      ),
                                ),
                            style: FilledButton.styleFrom(
                              // visualDensity: VisualDensity(horizontal: -4),
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              textStyle: TextStyle(fontSize: 12),
                              backgroundColor: Colors.green[600],
                            ),
                            child:
                                bill.billStatus == 1
                                    ? Row(
                                      spacing: 2,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                        bill: bill,
                                        myUser: myUser!,
                                      ),
                                ),
                            style: FilledButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              textStyle: TextStyle(fontSize: 12),

                              backgroundColor:
                                  Theme.of(context).colorScheme.error,
                            ),
                            child:
                                bill.billStatus == 0
                                    ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text('Rejected'),
                                        Icon(Icons.check_rounded),
                                      ],
                                    )
                                    : Text('Reject'),
                          ),
                        ),
                      ),
                      if (bill.billStatus != -1)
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
                                          bill: bill,
                                          myUser: myUser!,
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
                SizedBox(height: 12),
                if (bill.approvedBy != null)
                  Text(
                    '${bill.billStatus == 1
                        ? 'Approved by'
                        : bill.billStatus == 0
                        ? 'Rejected by'
                        : 'Updated by'}: ${bill.approvedBy}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
