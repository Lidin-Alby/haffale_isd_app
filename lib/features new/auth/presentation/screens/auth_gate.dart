import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/screens/promoter_dashboard_screen.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/auth_screen.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/admin_dashboard.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthBloc>()..add(AuthStarted()),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return switch (state) {
            AuthInitial() => Center(child: CircularProgressIndicator()),
            AuthSuccess(:var myUser) => _routeByRole(myUser),

            AuthError() => AuthScreen(),

            Unauthenticated() => AuthScreen(),
          };
        },
      ),
    );
  }

  Widget _routeByRole(MyUser myUser) {
    return switch (myUser.role) {
      null => Scaffold(body: Center(child: Text('Unauthorised User'))),
      Role.user => PromoterDashboardScreen(),
      Role.admin => AdminDashboard(),
      Role.manager => Text('Yet to Implement'),
    };
  }
}
