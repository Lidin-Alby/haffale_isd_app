import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/domain/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class Signup {
  final AuthRepository authRepository;

  Signup(this.authRepository);
  Future<Result<MyUser>> call(MyUser newUser, String password) {
    return authRepository.signup(newUser, password);
  }
}
