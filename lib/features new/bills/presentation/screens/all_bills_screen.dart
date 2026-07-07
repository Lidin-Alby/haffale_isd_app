import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/bills/presentation/bloc/bill_bloc.dart';
import 'package:isd_application/features%20new/bills/presentation/enums/bill_filter.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/bill_card.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class AllBillsScreen extends StatefulWidget {
  const AllBillsScreen({super.key, required this.myUser});
  final MyUser? myUser;

  @override
  State<AllBillsScreen> createState() => _AllBillsScreenState();
}

class _AllBillsScreenState extends State<AllBillsScreen> {
  ValueNotifier<String> searchNotifier = ValueNotifier('');
  ValueNotifier<BillFilter> billFilterNotifier = ValueNotifier(BillFilter.all);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Bills')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 20,
          children: [
            MyTextField(
              placeholder: 'Search Invoice Id',
              fillColor: Colors.white,
              icon: Icon(Icons.search),
              onChanged: (value) {
                searchNotifier.value = value;
              },
            ),
            ValueListenableBuilder(
              valueListenable: billFilterNotifier,
              builder: (context, billFilter, child) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 12,
                    children: [
                      ...BillFilter.values.map(
                        (filter) => InkWell(
                          borderRadius: BorderRadius.circular(6),
                          onTap: () {
                            billFilterNotifier.value = filter;
                          },
                          child: Ink(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              color:
                                  billFilter == filter
                                      ? Theme.of(context).colorScheme.primary
                                      : Color.fromARGB(255, 243, 244, 245),
                            ),
                            child: Text(
                              filter.label,
                              style: myFont.copyWith(
                                color:
                                    billFilter == filter ? Colors.white : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            BlocProvider.value(
              value:
                  sl<BillBloc>()..add(FetchBillsEvent(uid: widget.myUser!.uid)),
              child: BlocBuilder<BillBloc, BillState>(
                builder: (context, state) {
                  switch (state) {
                    case BillsInitial():
                      return Center(child: Text('Not Fetched'));
                    case BillsLoading():
                      return Center(child: CircularProgressIndicator());

                    case BillsLoaded(:var bills):
                      return Expanded(
                        child: ValueListenableBuilder(
                          valueListenable: billFilterNotifier,
                          builder: (context, _, child) {
                            return ValueListenableBuilder(
                              valueListenable: searchNotifier,
                              builder: (context, value, child) {
                                final filter = billFilterNotifier.value;
                                final filtered =
                                    bills.where((bill) {
                                      final matchStatus =
                                          filter.status == null ||
                                          filter.status == bill.billStatus;
                                      final matchSearch = bill.invoiceId
                                          .contains(value);
                                      return matchSearch && matchStatus;
                                    }).toList();
                                if (filtered.isEmpty) {
                                  return Center(child: Text('No Bill found'));
                                }
                                return ListView.builder(
                                  itemCount: filtered.length,
                                  itemBuilder: (context, index) {
                                    final bill = filtered[index];
                                    return BillCard(
                                      key: ValueKey(bill.invoiceId),
                                      bill: bill,
                                      promoter: widget.myUser,
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                      );

                    case BillsLoadError(:var error):
                      return Center(child: Text(error!));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
