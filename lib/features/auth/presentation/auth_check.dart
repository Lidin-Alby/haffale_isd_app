import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/features/auth/presentation/login.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/new_category_bloc.dart';
import 'package:isd_application/features/dashboard/presentation/admin_dashboard.dart';
import 'package:isd_application/features/dashboard/presentation/user_dashboard.dart';
import 'package:isd_application/features/bill_all/bloc/all_bill_bloc.dart';
import 'package:isd_application/features/bill_entry/bloc/bill_entry_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/add_cubit.dart';
import 'package:isd_application/features/dashboard/bloc/user_dashboard_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/features/deactivates/bloc/deactive_bloc.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.userRole == 'admin') {
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => AddCubit()),
              BlocProvider(
                create:
                    (context) =>
                        UserDashboardBloc()..add(FetchUserDetailsEvent()),
              ),

              BlocProvider(
                create:
                    (context) => BillEntryBloc(
                      context.read<UserDashboardBloc>(),
                      context.read<AllBillBloc>(),
                    ),
              ),
              BlocProvider(
                create:
                    (context) => AllBillBloc(context.read<UserDashboardBloc>()),
              ),
              BlocProvider(
                create:
                    (context) =>
                        IncentiveBloc(context.read<AdminDashboardBloc>())
                          ..add(FetchIncentivesEvent()),
              ),
            ],

            child: AdminDashboard(),
          );
        } else if (state.userRole == 'test-user' || state.userRole == 'user') {
          return MultiBlocProvider(
            providers: [
              // BlocProvider(create: (context) => AdminDashboardBloc()),

              // BlocProvider(create: (context) => AddCubit()),
              BlocProvider(
                create:
                    (context) =>
                        UserDashboardBloc()..add(FetchUserDetailsEvent()),
              ),
              BlocProvider(create: (context) => CategoryAndProductsBloc()),
              BlocProvider(
                create:
                    (context) => AllBillBloc(context.read<UserDashboardBloc>()),
              ),
              BlocProvider(
                create:
                    (context) => BillEntryBloc(
                      context.read<UserDashboardBloc>(),
                      context.read<AllBillBloc>(),
                    ),
              ),
            ],
            child: UserDashboard(),
          );
        } else if (state.userRole == 'out') {
          return OutOfSystem();
        } else {
          return Login();
        }
      },
    );
  }
}

class OutOfSystem extends StatelessWidget {
  const OutOfSystem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('You are out of system. Contact Admin.')),
    );
  }
}
