import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/manager_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/repositories/manager_dashboard_repository.dart';

class GetManagerDashboard {
  final ManagerDashboardRepository repository;

  GetManagerDashboard(this.repository);
  Future<Result<ManagerDashboard>> call(String teamId) {
    return repository.getManagerDashboard(teamId);
  }
}
