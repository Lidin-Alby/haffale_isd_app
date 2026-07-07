import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/data/datasources/manager_dashboard_remote_datasource.dart';
import 'package:isd_application/features%20new/dashboard_manager/data/models/promoter_summary_model.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/csv_structure.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/manager_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/repositories/manager_dashboard_repository.dart';

class ManagerDashboardRepositoryImpl implements ManagerDashboardRepository {
  final ManagerDashboardRemoteDatasource remoteDatasource;

  ManagerDashboardRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<ManagerDashboard>> getManagerDashboard(String teamId) async {
    try {
      final dashboard = await remoteDatasource.getManagerDashboard(teamId);
      return Success(dashboard);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<List<CsvStructure>>> getCSVData(
    String teamId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final data = await remoteDatasource.getCSVData(
        teamId,
        startDate,
        endDate,
      );
      return Success(data);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<List<PromoterSummaryModel>>> getMyPromoters(
    String teamId,
  ) async {
    try {
      final models = await remoteDatasource.getMyPromoters(teamId);
      return Success(models);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(ServerFailure(message: e.toString()));
    }
  }
}
