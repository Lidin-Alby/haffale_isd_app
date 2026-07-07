import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/data/datasources/auth_remote_datasource.dart';
import 'package:isd_application/shared/models/my_user_model.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<MyUser>> login(String email, String password) async {
    try {
      final userModel = await remoteDatasource.login(email, password);
      final user = MyUserModel.fromEntity(userModel);

      return Success(user);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<MyUser>> signup(MyUser newUser, String password) async {
    try {
      final user = MyUserModel.fromEntity(newUser);
      await remoteDatasource.signUp(user, password);
      return Success(newUser);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(ServerFailure(message: e.toString()));
    }
  }

  @override
  Stream<MyUser?> watchAuthState() {
    return remoteDatasource.watchAuthState.asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;
      final userModel = await remoteDatasource.getCurrentUserDetails();
      if (userModel == null) return null;
      return userModel.toEntity();
    });
  }

  @override
  Future<void> signOut() {
    return remoteDatasource.signOut();
  }

  @override
  Future<Result<void>> resetPassword(String email) async {
    try {
      await remoteDatasource.resetPassword(email);
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(ServerFailure(message: e.toString()));
    }
  }
}
