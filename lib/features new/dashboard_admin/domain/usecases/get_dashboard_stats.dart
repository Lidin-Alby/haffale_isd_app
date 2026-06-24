import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/entities/dashboard_stats.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/repositories/dashboard_repository.dart';

class GetDashboardStats {
  final DashboardRepository repository;
  GetDashboardStats(this.repository);
  Future<Result<DashboardStats>> call() {
    return repository.getDashboardStats();
  }
}
