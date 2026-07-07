import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/all_bills_screen.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/new_bill_screen.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/bloc/promoter_dashboard_bloc.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/bill_card.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/screens/widgets/color_coded_container.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/screens/widgets/info_select_container.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_drawer.dart';

class PromoterDashboardScreen extends StatefulWidget {
  const PromoterDashboardScreen({super.key});

  @override
  State<PromoterDashboardScreen> createState() =>
      _PromoterDashboardScreenState();
}

class _PromoterDashboardScreenState extends State<PromoterDashboardScreen> {
  DateTime now = DateTime.now();
  late ValueNotifier<DateTime> dateNotifier;
  final ValueNotifier<bool> isSpotNotifier = ValueNotifier(false);
  MyUser? myUser;
  String? uid;
  @override
  void initState() {
    now = DateTime(now.year, now.month);
    dateNotifier = ValueNotifier(now);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: Text('Dashboard')),
      body: SingleChildScrollView(
        child: BlocProvider(
          create: (context) {
            final authState = context.read<AuthBloc>().state;
            myUser = (authState as AuthSuccess).myUser;
            uid = myUser!.uid;
            return sl<PromoterDashboardBloc>()..add(
              FetchPromoterDashboard(
                uid: uid!,
                month: dateNotifier.value.month,
              ),
            );
          },
          child: BlocBuilder<PromoterDashboardBloc, PromoterDashboardState>(
            builder: (context, state) {
              switch (state) {
                case PromoterDashboardInitial():
                  return Text('Data not Fetched');
                case PromoterDashboardLoading():
                  return Center(child: CircularProgressIndicator());
                case PromoterDashboardLoaded(
                  :var promoterDashboard,
                  :var isRefreshing,
                ):
                  final self = promoterDashboard.self;
                  final spot = promoterDashboard.spot;

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: ValueListenableBuilder(
                          valueListenable: dateNotifier,
                          builder: (context, value, child) {
                            return Row(
                              children: [
                                Text(
                                  DateFormat('MMMM yyyy').format(value),
                                  style: myFont.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                Spacer(),

                                IconButton(
                                  iconSize: 20,
                                  onPressed:
                                      isRefreshing
                                          ? null
                                          : () {
                                            dateNotifier.value = DateTime(
                                              value.year,
                                              value.month - 1,
                                            );
                                            context
                                                .read<PromoterDashboardBloc>()
                                                .add(
                                                  FetchPromoterDashboard(
                                                    uid: uid!,
                                                    month:
                                                        dateNotifier
                                                            .value
                                                            .month,
                                                  ),
                                                );
                                          },
                                  icon: Icon(Icons.arrow_back_ios_new_rounded),
                                ),
                                IconButton(
                                  iconSize: 20,
                                  onPressed:
                                      value == now
                                          ? null
                                          : () {
                                            dateNotifier.value = DateTime(
                                              value.year,
                                              value.month + 1,
                                            );
                                            context
                                                .read<PromoterDashboardBloc>()
                                                .add(
                                                  FetchPromoterDashboard(
                                                    uid: uid!,
                                                    month:
                                                        dateNotifier
                                                            .value
                                                            .month,
                                                  ),
                                                );
                                          },
                                  icon: Icon(Icons.arrow_forward_ios_rounded),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                vertical: 24,
                                horizontal: 24,
                              ),
                              margin: EdgeInsets.symmetric(vertical: 24),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          ValueListenableBuilder(
                                            valueListenable: dateNotifier,
                                            builder: (context, value, child) {
                                              return Text(
                                                '${value.month == now.month ? 'Current Month' : DateFormat('MMMM yyyy').format(value)} Earnings',
                                                style: myFont.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 16,
                                                  color: Color(0xff434654),
                                                  letterSpacing: 1,
                                                ),
                                              );
                                            },
                                          ),
                                          Text(
                                            '₹${self.saleValue + spot.saleValue}',
                                            style: TextStyle(
                                              color:
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.primary,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 24,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      Icon(
                                        Icons.account_balance_wallet_rounded,
                                        color:
                                            Theme.of(
                                              context,
                                            ).colorScheme.secondary,
                                        size: 70,
                                      ),
                                    ],
                                  ),
                                  // SizedBox(height: 12),
                                  // Row(
                                  //   children: [
                                  //     Icon(
                                  //       Icons.trending_up,
                                  //       color: Color(0xff005438),
                                  //     ),
                                  //     Text(
                                  //       ' 12% increase from last month',
                                  //       style: myFont.copyWith(
                                  //         color: Color(0xff005438),
                                  //         fontWeight: FontWeight.w500,
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                ],
                              ),
                            ),
                            ValueListenableBuilder(
                              valueListenable: isSpotNotifier,
                              builder: (context, value, child) {
                                int selfTotalCount =
                                    self.paidCount +
                                    self.pendingCount +
                                    self.rejectedCount +
                                    self.approvedCount;
                                int spotTotalCount =
                                    spot.paidCount +
                                    spot.pendingCount +
                                    spot.rejectedCount +
                                    spot.approvedCount;
                                return Row(
                                  spacing: 16,
                                  children: [
                                    Expanded(
                                      child: InfoSelectContainer(
                                        selected: !value,
                                        iconData: Icons.person_outline,
                                        title: 'Myself',
                                        amount: self.allIncentiveAmt,
                                        progressValue:
                                            self.paidCount / selfTotalCount,
                                        onTap: () {
                                          isSpotNotifier.value = false;
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      child: InfoSelectContainer(
                                        selected: value,
                                        iconData: Icons.stars,
                                        title: 'Spot',
                                        amount: spot.allIncentiveAmt,
                                        progressValue:
                                            spot.paidCount / spotTotalCount,
                                        onTap: () {
                                          isSpotNotifier.value = true;
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            SizedBox(height: 16),
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ValueListenableBuilder(
                                valueListenable: isSpotNotifier,
                                builder: (context, value, child) {
                                  int approved =
                                      value
                                          ? spot.approvedCount
                                          : self.approvedCount;
                                  int pending =
                                      value
                                          ? spot.pendingCount
                                          : self.pendingCount;
                                  int paid =
                                      value ? spot.paidCount : self.paidCount;
                                  int rejected =
                                      value
                                          ? spot.rejectedCount
                                          : self.rejectedCount;
                                  return Column(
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
                                              value: approved,
                                              iconData: Icons.check_circle,
                                            ),
                                          ),
                                          Expanded(
                                            child: ColorCodedContainer(
                                              borderColor: Color(0xffBCC6D7),
                                              primaryColor: Color(0xff555F6D),
                                              secondaryColor: Color(0xffD6E0F1),
                                              title: 'Pending',
                                              value: pending,
                                              iconData:
                                                  Icons
                                                      .incomplete_circle_rounded,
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
                                              value: paid,
                                              iconData: Icons.payments,
                                            ),
                                          ),
                                          Expanded(
                                            child: ColorCodedContainer(
                                              borderColor: Color(0xffF1B4B0),
                                              primaryColor: Color(0xffBA1A1A),
                                              secondaryColor: Color(0xffFFDAD6),
                                              title: 'Rejected',
                                              value: rejected,
                                              iconData: Icons.cancel_rounded,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Recent Activity',
                                  style: myFont.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextButton(
                                  onPressed:
                                      () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => AllBillsScreen(
                                                myUser: myUser,
                                              ),
                                        ),
                                      ),
                                  child: Text('View All'),
                                ),
                              ],
                            ),
                            ValueListenableBuilder(
                              valueListenable: isSpotNotifier,
                              builder: (context, value, child) {
                                List monthBills =
                                    value ? spot.monthBills : self.monthBills;
                                return monthBills.isEmpty
                                    ? SizedBox(
                                      height: 100,
                                      child: Center(
                                        child: Text('No bills this month'),
                                      ),
                                    )
                                    : ListView.builder(
                                      itemCount: monthBills.length,

                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          child: BillCard(
                                            bill: monthBills[index],
                                          ),
                                        );
                                      },
                                    );
                              },
                            ),
                            SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ],
                  );

                case PromoterDashboardError(:var error):
                  return Center(child: Text(error!));
              }
            },
          ),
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
