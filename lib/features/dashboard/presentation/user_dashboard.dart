import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/features/bill_all/bloc/all_bill_bloc.dart';
import 'package:isd_application/features/bill_all/presentation/all_bills.dart';
import 'package:isd_application/features/bill_entry/bloc/bill_entry_bloc.dart';
import 'package:isd_application/features/bill_entry/presentation/new_bill_entry.dart';
import 'package:isd_application/features/dashboard/bloc/user_dashboard_bloc.dart';
import 'package:isd_application/features/details/presentation/bill_details.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/stats.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/user_info.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    TextStyle tableHeadingStyle = TextStyle(fontWeight: FontWeight.bold);
    Completer<void>? refreshCompleter;

    return Scaffold(
      appBar: AppBar(title: Text('Dashboard'), forceMaterialTransparency: true),
      body: BlocListener<UserDashboardBloc, UserDashboardState>(
        listener: (context, state) {
          if (state is UserDetailsLoaded) {
            refreshCompleter?.complete();
            refreshCompleter = null;
          }
        },
        child: RefreshIndicator(
          onRefresh: () {
            refreshCompleter = Completer<void>();
            context.read<UserDashboardBloc>().add(FetchUserDetailsEvent());
            return refreshCompleter!.future;
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: BlocBuilder<UserDashboardBloc, UserDashboardState>(
              builder: (context, state) {
                if (state is UserDetailsLoaded) {
                  MyUser user = state.myUser;

                  List<Bill> bills = user.bills ?? [];
                  Stats stats = user.stats ?? Stats();

                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        DateFormat('MMMM - yyyy').format(now),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 2),

                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  '${stats.rejectedMonthCount}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 32,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' REJECTED',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        style: TextStyle(
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.error,
                                        ),
                                      ),
                                      SizedBox(height: 2),

                                      Divider(
                                        color: Colors.grey[400],
                                        endIndent: 10,
                                      ),
                                      SizedBox(height: 3),

                                      Row(
                                        spacing: 5,
                                        children: [
                                          Icon(
                                            Icons.double_arrow_rounded,
                                            size: 13,
                                            // color: Colors.amber[800],
                                          ),
                                          Text(
                                            'Total - ${stats.billMonthCount}',
                                            style: TextStyle(fontSize: 11),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 2),
                                      Row(
                                        spacing: 5,
                                        children: [
                                          Icon(
                                            Icons.do_disturb_on_outlined,
                                            size: 13,
                                            color: Colors.amber[800],
                                          ),
                                          Text(
                                            'Approved - ${stats.approvedMonthCount}',
                                            style: TextStyle(fontSize: 11),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 4),
                                      Row(
                                        spacing: 5,
                                        children: [
                                          Icon(
                                            Icons.check_circle_outline_rounded,
                                            size: 13,
                                            color: Colors.green[700],
                                          ),
                                          Text(
                                            'Paid - ${stats.paidMonthCount}',
                                            style: TextStyle(fontSize: 11),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'Sales - ₹${stats.saleMonthValue}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 170,
                                  child: VerticalDivider(
                                    color: Colors.grey[400],
                                  ),
                                ),
                                SizedBox(width: 8),
                                BlocBuilder<AllBillBloc, AllBillState>(
                                  builder: (context, state) {
                                    return Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Overall',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 8),

                                          Text(
                                            'Total - ${stats.billCount}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              // fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            'Unpaid - ${stats.unpaidCount}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              // fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          // Text(
                                          //   'Paid - ${stats.paidCount}',
                                          //   style: TextStyle(
                                          //     fontSize: 11,
                                          //     // fontWeight: FontWeight.w,
                                          //   ),
                                          // ),
                                          SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: 20,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: Text.rich(
                                                      TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                'Paid  -  ₹${stats.paid}',
                                                            style: TextStyle(
                                                              color:
                                                                  Colors
                                                                      .green[700],
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text:
                                                                '\nUnpaid  -  ₹${stats.unpaid}',
                                                            style: TextStyle(
                                                              color:
                                                                  Theme.of(
                                                                        context,
                                                                      )
                                                                      .colorScheme
                                                                      .error,
                                                            ),
                                                          ),
                                                        ],
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          // SizedBox(height: 4),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              'Sales',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        bills.isEmpty
                            ? Padding(
                              padding: const EdgeInsets.only(top: 52),
                              child: Text('No sales made'),
                            )
                            : Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: InkWell(
                                    onTap:
                                        () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (_) => BlocProvider.value(
                                                  value:
                                                      context
                                                          .read<AllBillBloc>(),
                                                  child: AllBills(),
                                                ),
                                          ),
                                        ),
                                    child: Text(
                                      'View All',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        // fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),

                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: 6,
                                        ),
                                        child: Text(
                                          'Invoice ID',
                                          style: tableHeadingStyle,
                                        ),
                                      ),
                                    ),

                                    Expanded(
                                      child: Text(
                                        'Date',
                                        style: tableHeadingStyle,
                                      ),
                                    ),
                                    Expanded(child: Text('')),
                                  ],
                                ),
                                Divider(height: 0),
                                ListView.separated(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: bills.length,
                                  separatorBuilder:
                                      (context, index) => Divider(height: 0),
                                  itemBuilder: (context, index) {
                                    Bill bill = bills[index];
                                    return InkWell(
                                      onTap:
                                          () => Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder:
                                                  (context) =>
                                                      BillDetails(bi: bill),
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
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                      6,
                                                      10,
                                                      16,
                                                      10,
                                                    ),
                                                child: Tooltip(
                                                  message: bill.invoiceId,
                                                  child: Text(
                                                    bill.invoiceId,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            Expanded(
                                              child: Text(
                                                DateFormat(
                                                  'MMM dd, yyyy',
                                                ).format(bill.soldDate),
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  right: 8.0,
                                                ),
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Icon(
                                                    Icons.arrow_forward,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                      ],
                    ),
                  );
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Trizone ISD\n',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: appVersion,
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.logout_rounded),
                      title: Text('Logout'),
                      onTap: () {
                        context.read<AuthBloc>().add(OnLogoutPressed());
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final curretstate = context.read<UserDashboardBloc>().state;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => BlocProvider.value(
                    value: context.read<BillEntryBloc>(),
                    child: NewBillEntry(
                      myUser: (curretstate as UserDetailsLoaded).myUser,
                    ),
                  ),
            ),
          );
        },
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
