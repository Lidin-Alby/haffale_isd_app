import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/all_bills_screen.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/new_bill_screen.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/promoter%20dashboard/widgets/bill_card.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/promoter%20dashboard/widgets/color_coded_container.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/promoter%20dashboard/widgets/info_select_container.dart';

class PromoterDashboard extends StatefulWidget {
  const PromoterDashboard({super.key});

  @override
  State<PromoterDashboard> createState() => _PromoterDashboardState();
}

class _PromoterDashboardState extends State<PromoterDashboard> {
  DateTime now = DateTime.now();
  late DateTime selectedDate;
  @override
  void initState() {
    selectedDate = now;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    DateFormat('MMMM yyyy').format(selectedDate),
                    style: myFont.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Spacer(),
                  // DropdownButton(
                  //   underline: SizedBox(),
                  // style: myFont.copyWith(
                  //   fontWeight: FontWeight.bold,
                  //   fontSize: 20,
                  // ),
                  //   icon: Icon(Icons.keyboard_arrow_down_rounded),
                  //   value: selectedMonth,
                  //   items:
                  //       months
                  //           .map(
                  //             (month) => DropdownMenuItem(
                  //               value: month,
                  //               child: Text(month),
                  //             ),
                  //           )
                  //           .toList(),
                  //   onChanged: (value) {
                  //     selectedMonth = value.toString();
                  //   },
                  // ),
                  IconButton(
                    iconSize: 20,
                    onPressed: () {
                      setState(() {
                        selectedDate = DateTime(
                          selectedDate.year,
                          selectedDate.month - 1,
                        );
                      });
                    },
                    icon: Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  IconButton(
                    iconSize: 20,
                    onPressed: () {
                      setState(() {
                        selectedDate = DateTime(
                          selectedDate.year,
                          selectedDate.month + 1,
                        );
                      });
                    },
                    icon: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ],
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                    margin: EdgeInsets.symmetric(vertical: 24),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${selectedDate.month == now.month ? 'Current Month' : DateFormat('MMMM yyyy').format(selectedDate)} Earnings',
                                  style: myFont.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    color: Color(0xff434654),
                                    letterSpacing: 1,
                                  ),
                                ),
                                Text(
                                  '₹5,000',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            Icon(
                              Icons.account_balance_wallet_rounded,
                              color: Theme.of(context).colorScheme.secondary,
                              size: 70,
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.trending_up, color: Color(0xff005438)),
                            Text(
                              ' 12% increase from last month',
                              style: myFont.copyWith(
                                color: Color(0xff005438),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    spacing: 16,
                    children: [
                      Expanded(
                        child: InfoSelectContainer(
                          selected: true,
                          iconData: Icons.person_outline,
                          title: 'Myself',
                          amount: 4356,
                          progressValue: .7,
                        ),
                      ),
                      Expanded(
                        child: InfoSelectContainer(
                          selected: false,
                          iconData: Icons.stars,
                          title: 'Spot',
                          amount: 1445,
                          progressValue: .3,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      spacing: 16,
                      children: [
                        Row(
                          spacing: 16,
                          children: [
                            Expanded(
                              child: ColorCodedContainer(
                                borderColor: Color(0xffB7D2C9),
                                primaryColor: Color(0xff005438),
                                secondaryColor: Color(0xffE5F1ED),
                                title: 'Approved',
                                value: 8,
                                iconData: Icons.check_circle,
                              ),
                            ),
                            Expanded(
                              child: ColorCodedContainer(
                                borderColor: Color(0xffBCC6D7),
                                primaryColor: Color(0xff555F6D),
                                secondaryColor: Color(0xffD6E0F1),
                                title: 'Pending',
                                value: 6,
                                iconData: Icons.incomplete_circle_rounded,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            Expanded(
                              child: ColorCodedContainer(
                                borderColor: Color(0xffAFC1EF),
                                primaryColor: Color(0xff003FB1),
                                secondaryColor: Color(0xffDBE1FF),
                                title: 'Paid',
                                value: 12,
                                iconData: Icons.payments,
                              ),
                            ),
                            Expanded(
                              child: ColorCodedContainer(
                                borderColor: Color(0xffF1B4B0),
                                primaryColor: Color(0xffBA1A1A),
                                secondaryColor: Color(0xffFFDAD6),
                                title: 'Rejected',
                                value: 2,
                                iconData: Icons.cancel_rounded,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Activity',
                        style: myFont.copyWith(fontWeight: FontWeight.w600),
                      ),
                      TextButton(
                        onPressed:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AllBillsScreen(),
                              ),
                            ),
                        child: Text('View All'),
                      ),
                    ],
                  ),
                  ListView.builder(
                    itemCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: BillCard(),
                      );
                    },
                  ),
                  SizedBox(height: 75),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NewBillScreen()),
            ),
        label: Text('New Bill'),
        icon: Icon(Icons.add),
      ),
    );
  }
}
