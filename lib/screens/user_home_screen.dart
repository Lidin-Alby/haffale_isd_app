import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/new_sold_entry_screen.dart';
import 'package:isd_application/screens/sold_table_screen.dart';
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

  @override
  void initState() {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    _getUserDetails = _userViewModel.getSingleUser(uid);
    super.initState();
  }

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
              List<SoldProduct> soldProducts = user.soldProducts ?? [];
              var stats = _userViewModel.getStats(soldProducts);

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
                                                stats.units.toString(),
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
                                              '₹ ${stats.total - stats.paid}',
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
                                          text: stats.mostSold.value.toString(),
                                          style: TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        WidgetSpan(child: SizedBox(width: 4)),
                                        TextSpan(
                                          text: stats.mostSold.key,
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
                          'Sold Products',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    soldProducts.isEmpty
                        ? Padding(
                          padding: const EdgeInsets.only(top: 52),
                          child: Text('No items sold'),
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
                                              uid: user.uid,
                                              soldProducts: soldProducts,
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
                            DataTable(
                              columnSpacing: 40,
                              columns: [
                                DataColumn(label: Text('Name')),
                                DataColumn(
                                  // columnWidth: FixedColumnWidth(80),
                                  numeric: true,
                                  label: Text('Qty'),
                                ),
                                DataColumn(
                                  numeric: true,
                                  label: Text('Amount'),
                                ),
                                DataColumn(label: Text('Sold')),
                              ],
                              rows: [
                                for (var i in soldProducts)
                                  DataRow(
                                    cells: [
                                      DataCell(
                                        Tooltip(
                                          message: i.productName,
                                          child: SizedBox(
                                            width: 40,
                                            child: Text(
                                              i.productName,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                      ),
                                      DataCell(Text(i.qty.toString())),
                                      DataCell(Text(i.incentiveAmt.toString())),
                                      DataCell(
                                        Text(
                                          DateFormat(
                                            'MMM dd, yyyy',
                                          ).format(i.soldDate),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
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
      floatingActionButton: FloatingActionButton(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewSoldEntryScreen(user: user),
              ),
            ),
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
