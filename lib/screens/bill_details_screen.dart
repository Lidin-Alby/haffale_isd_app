import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';

class BillDetailsScreen extends StatelessWidget {
  const BillDetailsScreen({super.key, required this.bill});
  final Bill bill;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sale Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                        Text(DateFormat('dd-MM-yy').format(bill.uploadDate!)),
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
                    Text('Qty', style: TextStyle(fontWeight: FontWeight.bold)),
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
                      Text(soldProduct.qty.toString()),
                      Text(soldProduct.incentiveAmt.toString()),
                      Text(
                        (soldProduct.incentiveAmt * soldProduct.qty).toString(),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
