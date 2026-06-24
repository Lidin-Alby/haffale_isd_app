import 'package:flutter/material.dart';
import 'package:isd_application/features%20new/bills/presentation/enums/bill_filter.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_text_field.dart';

class AllBillsScreen extends StatelessWidget {
  const AllBillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Bills')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 24,
          children: [
            MyTextField(
              placeholder: 'Search Invoice Id',
              fillColor: Colors.white,
              icon: Icon(Icons.search),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 12,
                children: [
                  ...BillFilter.values.map(
                    (filter) => Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                        color: Color.fromARGB(255, 243, 244, 245),
                      ),
                      child: Text(filter.label),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
