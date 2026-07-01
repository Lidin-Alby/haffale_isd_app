import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/user_management/domain/repositories/user_management_repository.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class GetAllUsers {
  final UserManagementRepository repository;

  GetAllUsers(this.repository);
  Future<Result<List<MyUser>>> call() {
    return repository.getAllUsers();
  }
}
