import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/bill_details_screen.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class SoldTableScreen extends StatefulWidget {
  const SoldTableScreen({
    super.key,
    required this.bills,
    required this.dealer,
    required this.refresh,
  });
  final List<Bill> bills;
  final MyUser dealer;
  final VoidCallback refresh;

  @override
  State<SoldTableScreen> createState() => _SoldTableScreenState();
}

class _SoldTableScreenState extends State<SoldTableScreen> {
  final UserViewModel _userViewModel = UserViewModel();
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  TextStyle tableHeadingStyle = TextStyle(fontWeight: FontWeight.bold);

  int getTotalSalesValue(List<Bill> bills) {
    int total = 0;
    for (Bill bill in bills) {
      // print(total);
      for (SoldProduct soldProduct in bill.soldProducts) {
        print(soldProduct.value);
        // print(total);
        total += soldProduct.value;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sales'), forceMaterialTransparency: true),
      body: SingleChildScrollView(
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
                        child: Text('Invoice ID', style: tableHeadingStyle),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text('Items', style: tableHeadingStyle),
                    ),

                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Text('Amount', style: tableHeadingStyle),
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
                  itemCount: widget.bills.length,
                  separatorBuilder: (context, index) => Divider(height: 0),
                  itemBuilder: (context, index) {
                    Bill bill = widget.bills[index];
                    return InkWell(
                      onTap:
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => BillDetailsScreen(
                                    bill: bill,
                                    dealer: widget.dealer,
                                  ),
                            ),
                          ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,

                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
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
                          Expanded(
                            flex: 1,

                            child: Padding(
                              padding: const EdgeInsets.only(left: 16.0),
                              child: Text(
                                _categoryAndProductViewModel
                                    .getTotalQty(bill.soldProducts)
                                    .toString(),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 6),

                              child: Text(
                                _categoryAndProductViewModel
                                    .getOneBillIncentiveAmt(bill.soldProducts)
                                    .toString(),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,

                            child: Text(
                              DateFormat('MMM dd, yyyy').format(bill.soldDate),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: PopupMenuButton(
                              itemBuilder:
                                  (context) => [
                                    PopupMenuItem(
                                      child: Text('Delete'),
                                      onTap: () async {
                                        try {
                                          await _userViewModel.deleteEntry(
                                            widget.dealer.uid,
                                            bill,
                                          );
                                          setState(() {
                                            widget.bills.remove(bill);
                                          });
                                          if (mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              mySnackBar(
                                                context,
                                                message: 'Deleted Successfully',
                                                isError: false,
                                              ),
                                            );
                                          }
                                          widget.refresh();
                                        } catch (e) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            mySnackBar(
                                              context,
                                              message: e.toString(),
                                              isError: true,
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                  ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: SizedBox(
                    width: 150,
                    child: Divider(height: 0, thickness: 2),
                  ),
                ),
                SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(right: 48),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Sales: '),
                      Text(getTotalSalesValue(widget.bills).toString()),
                    ],
                  ),
                ),
              ],
            ),
            // DataTable(
            //   columnSpacing: 30,
            //   columns: [
            //     DataColumn(
            //       columnWidth: FlexColumnWidth(1.1),
            //       label: Text('Name'),
            //     ),
            //     DataColumn(
            //       columnWidth: FlexColumnWidth(.7),
            //       numeric: true,
            //       label: Text('Qty'),
            //     ),
            //     DataColumn(
            //       columnWidth: FlexColumnWidth(1.1),
            //       numeric: true,
            //       label: Text('Amount'),
            //     ),
            //     DataColumn(
            //       columnWidth: FlexColumnWidth(1.1),
            //       label: Text('Sold'),
            //     ),
            //     DataColumn(columnWidth: FlexColumnWidth(.8), label: Text('')),
            //   ],
            //   rows: [
            //     for (Bill soldProduct in widget.bills)
            //       DataRow(
            //         cells: [
            //           DataCell(
            //             Tooltip(
            //               message: soldProduct.productName,
            //               child: Text(
            //                 soldProduct.productName,
            //                 overflow: TextOverflow.ellipsis,
            //               ),
            //             ),
            //           ),
            //           DataCell(Text(soldProduct.qty.toString())),
            //           DataCell(Text(soldProduct.incentiveAmt.toString())),
            //           DataCell(
            //             Text(
            //               DateFormat(
            //                 'MMM dd, yyyy',
            //               ).format(soldProduct.soldDate),
            //             ),
            //           ),
            //           DataCell(

            //             // InkWell(onTap: () {}, child: Icon(Icons.more_vert)),
            //           ),
            //         ],
            //       ),
            //   ],
            // ),
          ),
        ),
      ),
    );
  }
}
