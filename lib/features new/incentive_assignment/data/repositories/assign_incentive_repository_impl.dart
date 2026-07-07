import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentive_assignment/data/datasource/assign_incentive_remote_datasource.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/repositories/assign_incentive_repository.dart';

class AssignIncentiveRepositoryImpl implements AssignIncentiveRepository {
  final AssignIncentiveRemoteDatasource remoteDatasource;

  AssignIncentiveRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<String>> assignIncentive(
    List<String> uids,
    String incentiveId,
    String incentiveName,
  ) async {
    try {
      final incentive = await remoteDatasource.assignIncentiveToPromoter(
        uids,
        incentiveId,
        incentiveName,
      );
      return Success(incentive);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
