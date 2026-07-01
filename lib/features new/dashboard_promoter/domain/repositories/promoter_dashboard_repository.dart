import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/entites/promoter_dashboard.dart';

abstract class PromoterDashboardRepository {
  Future<Result<PromoterDashboard>> getPromoterDashboard(String uid, int month);
}
