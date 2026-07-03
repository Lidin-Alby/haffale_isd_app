import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/user_management/data/datasources/user_management_remote_datasource.dart';
import 'package:isd_application/features%20new/user_management/domain/repositories/user_management_repository.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/models/my_user_model.dart';

class UserManagementRepositoryImpl implements UserManagementRepository {
  final UserManagementRemoteDatasource remoteDatasource;

  UserManagementRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<List<MyUserModel>>> getAllUsers() async {
    try {
      final userModels = await remoteDatasource.getAllUsers();
      return Success(userModels);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> updateRole(String uid, Role updateRole) async {
    try {
      await remoteDatasource.updateUserRole(uid, updateRole);
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
