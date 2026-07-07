import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/csv_structure.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/repositories/manager_dashboard_repository.dart';

class GetCsvData {
  final ManagerDashboardRepository repository;

  GetCsvData(this.repository);
  Future<Result<List<CsvStructure>>> call(
    String teamId,
    DateTime startDate,
    DateTime endDate,
  ) {
    return repository.getCSVData(teamId, startDate, endDate);
  }
}
