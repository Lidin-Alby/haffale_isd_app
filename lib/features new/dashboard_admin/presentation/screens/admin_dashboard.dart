import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/bloc/dashboard_admin_bloc.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/widgets/dashboard_card.dart';
import 'package:isd_application/features%20new/incentives/presentation/incentives_screen.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/screens/promoters_management.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/team%20assignment/team_managers.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocProvider(
            create:
                (context) =>
                    sl<DashboardAdminBloc>()..add(FetchDashboardAdminStats()),
            child: BlocBuilder<DashboardAdminBloc, DashboardAdminState>(
              builder: (context, state) {
                if (state is DashboardAdminLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is DashboardAdminLoaded) {
                  final dashboardStats = state.dashboardStats;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 24,
                    children: [
                      DashboardCard(
                        onTap: () {},
                        head: Text(
                          'Total Promoters',
                          style: myFont.copyWith(fontWeight: FontWeight.w600),
                        ),
                        tail: Text(
                          dashboardStats.totalPromoters.toString(),
                          style: myFont.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 32,
                          ),
                        ),
                      ),
                      DashboardCard(
                        onTap: () {},
                        head: Text(
                          'Total Managers',
                          style: myFont.copyWith(fontWeight: FontWeight.w600),
                        ),
                        tail: Text(
                          dashboardStats.totalManagers.toString(),
                          style: myFont.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 32,
                          ),
                        ),
                      ),
                      Text(
                        'Management Hub',
                        style: myFont.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                      DashboardCard(
                        onTap:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => IncentivesScreen(),
                              ),
                            ),
                        head: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xffD6E0F1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.layers_outlined, size: 32),
                        ),
                        tail: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Incentives',
                              style: myFont.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'New incentives and products',
                              style: myFont.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      DashboardCard(
                        onTap:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TeamManagers(),
                              ),
                            ),
                        head: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xffD6E0F1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.groups_outlined, size: 32),
                        ),
                        tail: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Team Assignment',
                              style: myFont.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Assign promoters to manager',
                              style: myFont.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      DashboardCard(
                        onTap:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PromotersManagement(),
                              ),
                            ),
                        head: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xffD6E0F1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.person_search_outlined, size: 32),
                        ),
                        tail: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Promoters Management',
                              style: myFont.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Assign incentives to promoters',
                              style: myFont.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 75),
                    ],
                  );
                } else if (state is DashboardAdminError) {
                  return Text(state.message!);
                }
                return SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}
