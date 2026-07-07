import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/promoters/data/datasources/promoters_remote_datasource.dart';
import 'package:isd_application/features%20new/promoters/domain/repositories/promoters_repository.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class PromotersRepositoryImpl implements PromotersRepository {
  final PromotersRemoteDatasource remoteDatasource;

  PromotersRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<List<MyUser>>> getAllPromoters() async {
    try {
      final users = await remoteDatasource.getAllPromoters();
      return Success(users);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
