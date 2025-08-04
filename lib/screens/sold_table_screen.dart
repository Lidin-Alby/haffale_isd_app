import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class SoldTableScreen extends StatefulWidget {
  const SoldTableScreen({
    super.key,
    required this.soldProducts,
    required this.uid,
    required this.refresh,
  });
  final List<SoldProduct> soldProducts;
  final String uid;
  final VoidCallback refresh;

  @override
  State<SoldTableScreen> createState() => _SoldTableScreenState();
}

class _SoldTableScreenState extends State<SoldTableScreen> {
  final UserViewModel _userViewModel = UserViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sold Products'),
        forceMaterialTransparency: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topCenter,
            child: DataTable(
              columnSpacing: 30,
              columns: [
                DataColumn(
                  columnWidth: FlexColumnWidth(1.1),
                  label: Text('Name'),
                ),
                DataColumn(
                  columnWidth: FlexColumnWidth(.7),
                  numeric: true,
                  label: Text('Qty'),
                ),
                DataColumn(
                  columnWidth: FlexColumnWidth(1.1),
                  numeric: true,
                  label: Text('Amount'),
                ),
                DataColumn(
                  columnWidth: FlexColumnWidth(1.1),
                  label: Text('Sold'),
                ),
                DataColumn(columnWidth: FlexColumnWidth(.8), label: Text('')),
              ],
              rows: [
                for (SoldProduct soldProduct in widget.soldProducts)
                  DataRow(
                    cells: [
                      DataCell(
                        Tooltip(
                          message: soldProduct.productName,
                          child: Text(
                            soldProduct.productName,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      DataCell(Text(soldProduct.qty.toString())),
                      DataCell(Text(soldProduct.incentiveAmt.toString())),
                      DataCell(
                        Text(
                          DateFormat(
                            'MMM dd, yyyy',
                          ).format(soldProduct.soldDate),
                        ),
                      ),
                      DataCell(
                        PopupMenuButton(
                          itemBuilder:
                              (context) => [
                                PopupMenuItem(
                                  child: Text('Delete'),
                                  onTap: () async {
                                    try {
                                      await _userViewModel.deleteEntry(
                                        widget.uid,
                                        soldProduct,
                                      );
                                      setState(() {
                                        widget.soldProducts.remove(soldProduct);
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

                        // InkWell(onTap: () {}, child: Icon(Icons.more_vert)),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
