import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/promoter_summary.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/repositories/manager_dashboard_repository.dart';

class GetMyPromoters {
  final ManagerDashboardRepository repository;

  GetMyPromoters(this.repository);
  Future<Result<List<PromoterSummary>>> call(String teamId) {
    return repository.getMyPromoters(teamId);
  }
}
