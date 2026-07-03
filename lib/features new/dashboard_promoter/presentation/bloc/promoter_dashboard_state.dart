part of 'promoter_dashboard_bloc.dart';

sealed class PromoterDashboardState {}

class PromoterDashboardInitial extends PromoterDashboardState {}

class PromoterDashboardLoading extends PromoterDashboardState {}

class PromoterDashboardLoaded extends PromoterDashboardState {
  final PromoterDashboard promoterDashboard;
  final bool isRefreshing;

  PromoterDashboardLoaded({
    required this.promoterDashboard,
    this.isRefreshing = false,
  });
}

class PromoterDashboardError extends PromoterDashboardState {
  final String? error;

  PromoterDashboardError(this.error);
}
