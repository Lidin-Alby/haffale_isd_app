import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/bill_all/bloc/all_bill_bloc.dart';
import 'package:isd_application/features/details/presentation/bill_details.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class AllBills extends StatelessWidget {
  const AllBills({super.key});

  @override
  Widget build(BuildContext context) {
    Completer<void>? refreshCompleter;
    TextStyle tableHeadingStyle = TextStyle(fontWeight: FontWeight.bold);

    final allBillBloc = context.read<AllBillBloc>();
    final allBillBlocState = allBillBloc.state;
    if (allBillBlocState.loading && !allBillBlocState.loaded) {
      allBillBloc.add(FetchAllBillsEvent());
    }

    return Scaffold(
      appBar: AppBar(title: Text('Sales'), forceMaterialTransparency: true),
      body: BlocConsumer<AllBillBloc, AllBillState>(
        listener: (context, state) {
          if (state.loaded) {
            refreshCompleter?.complete();
            refreshCompleter = null;
          }
          if (state.loading) {
            context.read<AllBillBloc>().add(FetchAllBillsEvent());
          }
          if (state.deleting) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.black,
                behavior: SnackBarBehavior.floating,
                content: Row(
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 12),
                    Text('Deleting...', style: TextStyle(color: Colors.white)),
                  ],
                ),
                duration: Duration(minutes: 1),
              ),
            );
          }
          if (state.deleted) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              mySnackBar(
                context,
                message: 'Deleted Successfully',
                isError: false,
              ),
            );
          }
          if (state.deleteError != null) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();

            ScaffoldMessenger.of(context).showSnackBar(
              mySnackBar(
                context,
                message: state.deleteError.toString(),
                isError: true,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.error != null) {
            return Text(state.error.toString());
          }
          if (state.loading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state.loaded && state.allBills.isEmpty) {
            return Center(child: Text('No sales records found.'));
          }
          List<Bill> allBills = state.allBills;
          return RefreshIndicator(
            onRefresh: () {
              refreshCompleter = Completer<void>();
              allBillBloc.add(FetchAllBillsEvent());
              return refreshCompleter!.future;
            },
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 2,

                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                'Invoice ID',
                                style: tableHeadingStyle,
                              ),
                            ),
                          ),

                          Expanded(
                            flex: 2,
                            child: Text('Sold on', style: tableHeadingStyle),
                          ),
                          Expanded(flex: 1, child: Text('')),
                        ],
                      ),
                      Divider(height: 0),
                      ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: allBills.length,
                        separatorBuilder:
                            (context, index) => Divider(height: 0),
                        itemBuilder: (context, index) {
                          Bill bill = allBills[index];
                          return InkWell(
                            onTap:
                                () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BillDetails(bi: bill),
                                  ),
                                ),
                            child: Container(
                              color:
                                  bill.isPaid
                                      ? Colors.green[100]
                                      : bill.billStatus == 0
                                      ? Colors.red[100]
                                      : bill.billStatus == 1
                                      ? Colors.amber[200]
                                      : null,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,

                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 4,
                                      ),
                                      child: Tooltip(
                                        message: bill.invoiceId,
                                        child: SizedBox(
                                          width: 40,
                                          child: Text(
                                            bill.invoiceId,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Expanded(
                                  //   flex: 1,

                                  //   child: Padding(
                                  //     padding: const EdgeInsets.only(left: 16.0),
                                  //     child: Text(
                                  //       _categoryAndProductViewModel
                                  //           .getTotalQty(bill.soldProducts)
                                  //           .toString(),
                                  //     ),
                                  //   ),
                                  // ),
                                  // Expanded(
                                  //   flex: 2,
                                  //   child: Padding(
                                  //     padding: const EdgeInsets.only(left: 6),

                                  //     child: Text(
                                  //       _categoryAndProductViewModel
                                  //           .getOneBillIncentiveAmt(bill.soldProducts)
                                  //           .toString(),
                                  //     ),
                                  //   ),
                                  // ),
                                  Expanded(
                                    flex: 2,

                                    child: Text(
                                      DateFormat(
                                        'MMM dd, yyyy',
                                      ).format(bill.soldDate),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: PopupMenuButton(
                                      itemBuilder:
                                          (context) => [
                                            PopupMenuItem(
                                              child: Text('Delete'),
                                              onTap: () {
                                                context.read<AllBillBloc>().add(
                                                  DeleteBillEvent(bill),
                                                );
                                              },
                                            ),
                                          ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      // Align(
                      //   alignment: Alignment.bottomRight,
                      //   child: SizedBox(
                      //     width: 150,
                      //     child: Divider(height: 0, thickness: 2),
                      //   ),
                      // ),
                      // SizedBox(height: 14),
                      // Padding(
                      //   padding: const EdgeInsets.only(right: 48),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.end,
                      //     children: [
                      //       Text('Sales: '),
                      //       Text(getTotalSalesValue(widget.bills).toString()),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
