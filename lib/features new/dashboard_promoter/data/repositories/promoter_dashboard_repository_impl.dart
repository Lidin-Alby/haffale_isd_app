import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_promoter/data/datasources/promoter_dashboard_remote_datasource.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/entites/promoter_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/repositories/promoter_dashboard_repository.dart';

class PromoterDashboardRepositoryImpl implements PromoterDashboardRepository {
  final PromoterDashboardRemoteDatasource remoteDatasource;

  PromoterDashboardRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<PromoterDashboard>> getPromoterDashboard(
    String uid,
    int month,
  ) async {
    try {
      final result = await remoteDatasource.getPromoterDashboardData(
        uid,
        month,
      );
      return Success(result);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.toString()));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
