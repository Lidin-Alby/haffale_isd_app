part of 'manager_dashboard_bloc.dart';

abstract class ManagerDashboardEvent {}

class FetchManagerDashboardEvent extends ManagerDashboardEvent {
  final String teamId;

  FetchManagerDashboardEvent(this.teamId);
}
