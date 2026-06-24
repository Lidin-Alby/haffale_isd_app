import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/domain/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class Login {
  final AuthRepository authRepository;

  Login(this.authRepository);
  Future<Result<MyUser>> call(String email, String password) {
    return authRepository.login(email, password);
  }
}
