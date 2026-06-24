import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_admin/data/datasources/dashboard_remote_datasource.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/entities/dashboard_stats.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDatasource remoteDatasource;

  DashboardRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Result<DashboardStats>> getDashboardStats() async {
    try {
      final stats = await remoteDatasource.getDashboardStats();
      return Success(stats);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
