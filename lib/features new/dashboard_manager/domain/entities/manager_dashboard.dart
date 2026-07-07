import 'package:isd_application/features%20new/dashboard_manager/domain/entities/promoter_summary.dart';

class ManagerDashboard {
  final double totalValue;
  final int pending;
  // final int totalPromoters;
  // final int totalActivePromoters;
  final List<PromoterSummary> promoters;

  ManagerDashboard({
    required this.totalValue,
    required this.pending,
    // required this.totalPromoters,
    // required this.totalActivePromoters,
    required this.promoters,
  });
}
