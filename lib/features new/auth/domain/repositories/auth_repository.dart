import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/shared/entities/my_user.dart';

abstract class AuthRepository {
  Stream<MyUser?> watchAuthState();
  Future<Result<MyUser>> login(String email, String password);
  Future<Result<MyUser>> signup(MyUser newUser, String password);
  Future<void> signOut();
  Future<Result<void>> resetPassword(String email);
}
