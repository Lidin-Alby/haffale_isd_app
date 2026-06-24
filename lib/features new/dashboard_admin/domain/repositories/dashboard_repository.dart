import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/entities/dashboard_stats.dart';

abstract class DashboardRepository {
  Future<Result<DashboardStats>> getDashboardStats();
}
