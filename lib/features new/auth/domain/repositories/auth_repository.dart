import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/domain/entities/my_user.dart';

abstract class AuthRepository {
  Future<Result<MyUser>> login(String email, String password);
  Future<Result<MyUser>> signup(MyUser newUser, String password);
}
