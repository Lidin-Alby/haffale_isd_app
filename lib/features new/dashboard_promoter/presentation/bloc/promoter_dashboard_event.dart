part of 'promoter_dashboard_bloc.dart';

sealed class PromoterDashboardEvent {}

class FetchPromoterDashboard extends PromoterDashboardEvent {
  final String uid;
  final int month;

  FetchPromoterDashboard({required this.uid, required this.month});
}
