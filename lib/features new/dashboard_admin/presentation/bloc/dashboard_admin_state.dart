part of 'dashboard_admin_bloc.dart';

sealed class DashboardAdminState {}

class DashboardAdminInitial extends DashboardAdminState {}

class DashboardAdminLoading extends DashboardAdminState {}

class DashboardAdminLoaded extends DashboardAdminState {
  final DashboardStats dashboardStats;

  DashboardAdminLoaded({required this.dashboardStats});
}

class DashboardAdminError extends DashboardAdminState {
  final String? message;

  DashboardAdminError({required this.message});
}
