import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/entites/promoter_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/repositories/promoter_dashboard_repository.dart';

class GetPromoterDashboard {
  final PromoterDashboardRepository repository;

  GetPromoterDashboard(this.repository);
  Future<Result<PromoterDashboard>> call(String uid, int month) {
    return repository.getPromoterDashboard(uid, month);
  }
}
