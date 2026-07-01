import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class SignOut {
  final AuthRepository repository;

  SignOut(this.repository);
  Future<void> call() {
    return repository.signOut();
  }
}
