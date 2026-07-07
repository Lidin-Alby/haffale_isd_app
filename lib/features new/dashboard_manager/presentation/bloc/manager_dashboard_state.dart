part of 'manager_dashboard_bloc.dart';

sealed class ManagerDashboardState {}

class ManagerDashboardInitial extends ManagerDashboardState {}

class ManagerDashboardLoading extends ManagerDashboardState {}

class ManangerDashboardLoaded extends ManagerDashboardState {
  final ManagerDashboard managerDashboard;

  ManangerDashboardLoaded(this.managerDashboard);
}

class ManagerDashboardError extends ManagerDashboardState {
  final String? error;

  ManagerDashboardError(this.error);
}
