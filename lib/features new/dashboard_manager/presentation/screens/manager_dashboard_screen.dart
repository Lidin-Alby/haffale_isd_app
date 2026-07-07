import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/all_bills_screen.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/bloc/manager_dashboard_bloc.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/screens/widgets/csv_download_dialog.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_drawer.dart';

class ManagerDashboardScreen extends StatefulWidget {
  const ManagerDashboardScreen({super.key});

  @override
  State<ManagerDashboardScreen> createState() => _ManagerDashboardScreenState();
}

class _ManagerDashboardScreenState extends State<ManagerDashboardScreen> {
  DateTime now = DateTime.now();
  MyUser? myUser;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: BlocProvider(
          create: (context) {
            final authState = context.read<AuthBloc>().state;
            myUser = (authState as AuthSuccess).myUser;

            return sl<ManagerDashboardBloc>()
              ..add(FetchManagerDashboardEvent(myUser!.teamId!));
          },

          child: BlocBuilder<ManagerDashboardBloc, ManagerDashboardState>(
            builder: (context, state) {
              switch (state) {
                case ManagerDashboardInitial():
                  return Center(child: Text('Not fetched'));
                case ManagerDashboardLoading():
                  return Center(child: CircularProgressIndicator());

                case ManangerDashboardLoaded(:var managerDashboard):
                  return Column(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            DateFormat('MMMM yyyy').format(now),
                            style: myFont.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              foregroundColor: Colors.black,
                              visualDensity: VisualDensity(vertical: -3),
                            ),
                            onPressed:
                                () => showModalBottomSheet(
                                  backgroundColor: Colors.white,
                                  enableDrag: true,
                                  isScrollControlled: true,
                                  // showDragHandle: true,
                                  context: context,
                                  builder:
                                      (context) => CsvDownloadDialog(
                                        teamId: myUser!.teamId!,
                                      ),
                                ),
                            icon: Icon(Icons.file_download_outlined),
                            label: Text('Export'),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 16,
                        children: [
                          MyContainer(
                            width: double.infinity,
                            padding: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Total Team Earnings',
                                  style: myFont.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '₹${managerDashboard.totalValue}',
                                  style: myFont.copyWith(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          MyContainer(
                            width: double.infinity,
                            padding: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${managerDashboard.pending}',
                                  style: myFont.copyWith(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  'Pending',
                                  style: myFont.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // MyContainer(
                          //   width: double.infinity,
                          //   padding: 16,
                          //   child: Column(
                          //     crossAxisAlignment: CrossAxisAlignment.start,
                          //     children: [
                          //       Text(
                          //         '32/33',
                          //         style: myFont.copyWith(
                          //           fontSize: 24,
                          //           fontWeight: FontWeight.w600,
                          //         ),
                          //       ),
                          //       Text(
                          //         'Active Agents',
                          //         style: myFont.copyWith(
                          //           fontSize: 12,
                          //           fontWeight: FontWeight.w500,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                      Expanded(
                        child: Column(
                          spacing: 16,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Pending Actions',
                                  style: myFont.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    visualDensity: VisualDensity(vertical: -3),
                                  ),
                                  child: Text('View All'),
                                ),
                              ],
                            ),

                            // Container(
                            //   padding: EdgeInsets.all(4),
                            //   decoration: BoxDecoration(
                            //     color: Color(0xffEDEEEF),
                            //     borderRadius: BorderRadius.circular(8),
                            //   ),
                            //   child: Row(
                            //     children:
                            //         BillFilter.values.map((e) {
                            //           if (e != BillFilter.paid && e != BillFilter.all) {
                            //             return Expanded(child: FilterButton());
                            //           }
                            //           return SizedBox.shrink();
                            //         }).toList(),
                            //   ),
                            // ),
                            Expanded(
                              child: ListView.builder(
                                itemCount: managerDashboard.promoters.length,
                                itemBuilder: (context, index) {
                                  final promoter =
                                      managerDashboard.promoters[index];
                                  return InkWell(
                                    borderRadius: BorderRadius.circular(8),
                                    onTap:
                                        () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => AllBillsScreen(
                                                  myUser: promoter.myUser,
                                                ),
                                          ),
                                        ),
                                    child: Ink(
                                      padding: EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                promoter.myUser.fullName,
                                                style: myFont.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              Text(
                                                '${promoter.pending} Pending',
                                                style: myFont.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                  color: Color(0xff434654),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Spacer(),
                                          Column(
                                            children: [
                                              Text(
                                                'Total Value',
                                                style: myFont.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                  color: Color(0xff434654),
                                                ),
                                              ),
                                              Text(
                                                '₹${promoter.saleValue}',
                                                style: myFont.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color:
                                                      Theme.of(
                                                        context,
                                                      ).colorScheme.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(width: 16),
                                          Icon(Icons.arrow_forward_ios),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                case ManagerDashboardError(:var error):
                  return Center(child: Text(error!));
              }
            },
          ),
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
