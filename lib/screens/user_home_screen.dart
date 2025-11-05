import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/bill_details_screen.dart';
import 'package:isd_application/screens/new_sold_entry_screen.dart';
import 'package:isd_application/screens/sold_table_screen.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
import 'package:isd_application/viewModel/user_view_model.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  late Future _getUserDetails;
  late MyUser user;
  final UserViewModel _userViewModel = UserViewModel();
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  late String uid;

  @override
  void initState() {
    uid = FirebaseAuth.instance.currentUser!.uid;

    _getUserDetails = _userViewModel.getSingleUser(uid);
    super.initState();
  }

  TextStyle tableHeadingStyle = TextStyle(fontWeight: FontWeight.bold);

  @override
  Widget build(BuildContext context) {
    Future<void> signOut() async {
      await FirebaseAuth.instance.signOut();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        forceMaterialTransparency: true,
        actions: [
          IconButton(onPressed: signOut, icon: Icon(Icons.logout_rounded)),
        ],
      ),
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: _getUserDetails,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              user = snapshot.data;

              List<Bill> bills = user.bills ?? [];
              var stats = _categoryAndProductViewModel.getPaymentStats(bills);

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Incentives',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black54,
                                      fontSize: 14,
                                    ),
                                  ),
                                  SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          SizedBox(
                                            height: 65,
                                            width: 65,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 8,
                                              value:
                                                  stats.total == 0
                                                      ? 0
                                                      : stats.paid /
                                                          stats.total,
                                              strokeCap: StrokeCap.round,
                                              backgroundColor: Colors.white,
                                            ),
                                          ),
                                          Column(
                                            children: [
                                              Text(
                                                'Units',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                stats.totalQty.toString(),
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(
                                          horizontal: 22,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                          children: [
                                            Text(
                                              '₹ ${stats.total}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              '₹ ${stats.paid}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.green[700],
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              '₹ ${stats.unPaid}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.red,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 100,
                              child: VerticalDivider(color: Colors.grey[400]),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Top Sold',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black54,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              _categoryAndProductViewModel
                                                  .getTopSeller(bills)
                                                  .value
                                                  .toString(),
                                          style: TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        WidgetSpan(child: SizedBox(width: 4)),
                                        TextSpan(
                                          text:
                                              _categoryAndProductViewModel
                                                  .getTopSeller(bills)
                                                  .key,
                                          style: TextStyle(
                                            fontSize: 12,
                                            // fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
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
                                            (context) => SoldTableScreen(
                                              dealer: user,
                                              bills: bills,
                                              refresh: () {
                                                setState(() {
                                                  _getUserDetails =
                                                      _userViewModel
                                                          .getSingleUser(
                                                            user.uid,
                                                          );
                                                });
                                              },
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
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    child: Text(
                                      'Invoice ID',
                                      style: tableHeadingStyle,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 22.0),
                                    child: Text(
                                      'Items',
                                      style: tableHeadingStyle,
                                    ),
                                  ),
                                ),

                                Expanded(
                                  child: Text(
                                    'Amount',
                                    style: tableHeadingStyle,
                                  ),
                                ),

                                Expanded(
                                  child: Text('Sold', style: tableHeadingStyle),
                                ),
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
                                              (context) => BillDetailsScreen(
                                                bill: bill,
                                                dealer: user,
                                              ),
                                        ),
                                      ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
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
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 22.0,
                                          ),
                                          child: Text(
                                            _categoryAndProductViewModel
                                                .getTotalQty(bill.soldProducts)
                                                .toString(),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          _categoryAndProductViewModel
                                              .getOneBillIncentiveAmt(
                                                bill.soldProducts,
                                              )
                                              .toString(),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          DateFormat(
                                            'MMM dd, yyyy',
                                          ).format(bill.soldDate),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),

                            // DataTable(
                            //   columnSpacing: 40,
                            //   columns: [],
                            //   rows: [
                            //
                            //   ],
                            // ),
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
      floatingActionButton: FloatingActionButton(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) => NewSoldEntryScreen(
                      user: user,
                      refresh: () {
                        setState(() {
                          _getUserDetails = _userViewModel.getSingleUser(uid);
                        });
                      },
                    ),
              ),
            ),
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
