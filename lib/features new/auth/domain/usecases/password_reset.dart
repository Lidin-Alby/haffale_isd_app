import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class PasswordReset {
  final AuthRepository repository;

  PasswordReset(this.repository);
  Future<Result<void>> call(String email) {
    return repository.resetPassword(email);
  }
}
