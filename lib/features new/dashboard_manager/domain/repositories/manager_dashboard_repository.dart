import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/csv_structure.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/manager_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/promoter_summary.dart';

abstract class ManagerDashboardRepository {
  Future<Result<ManagerDashboard>> getManagerDashboard(String teamId);
  Future<Result<List<CsvStructure>>> getCSVData(
    String teamId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<Result<List<PromoterSummary>>> getMyPromoters(String teamId);
}
