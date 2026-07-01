import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class WatchAuth {
  final AuthRepository authRepository;

  WatchAuth(this.authRepository);
  Stream<MyUser?> call() => authRepository.watchAuthState();
}
