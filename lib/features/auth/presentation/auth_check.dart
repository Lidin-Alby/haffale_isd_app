import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/auth/presentation/login.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/features/dashboard/presentation/admin_dashboard.dart';
import 'package:isd_application/features/dashboard/presentation/user_dashboard.dart';
import 'package:isd_application/features/bill_all/bloc/all_bill_bloc.dart';
import 'package:isd_application/features/bill_entry/bloc/bill_entry_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/add_cubit.dart';
import 'package:isd_application/features/dashboard/bloc/user_dashboard_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/service/auth_service.dart';

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasData) {
          return FutureBuilder(
            future: authService.fetchUserRole(snapshot.data!.uid),
            builder: (context, roleSnapshot) {
              if (roleSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }
              final role = roleSnapshot.data;
              if (role == 'admin') {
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
                          (context) =>
                              AllBillBloc(context.read<UserDashboardBloc>()),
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
              } else if (role == 'test-user' || role == 'user') {
                return MultiBlocProvider(
                  providers: [
                    // BlocProvider(create: (context) => AdminDashboardBloc()),

                    // BlocProvider(create: (context) => AddCubit()),
                    BlocProvider(
                      create:
                          (context) =>
                              UserDashboardBloc()..add(FetchUserDetailsEvent()),
                    ),
                    BlocProvider(
                      create: (context) => CategoryAndProductsBloc(),
                    ),
                    BlocProvider(
                      create:
                          (context) =>
                              AllBillBloc(context.read<UserDashboardBloc>()),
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
              } else if (role == 'out') {
                return OutOfSystem();
              } else {
                return Text('Unkown user');
              }
            },
          );
        } else {
          return Login();
        }
      },
    );
    // BlocBuilder<AuthBloc, AuthState>(
    //   builder: (context, state) {
    //     if (state.isChecking) {
    //       return Scaffold(body: Center(child: CircularProgressIndicator()));
    //     }

    //   },
    // );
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
