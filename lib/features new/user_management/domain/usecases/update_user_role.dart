import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/user_management/domain/repositories/user_management_repository.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class UpdateUserRole {
  final UserManagementRepository repository;

  UpdateUserRole(this.repository);
  Future<Result<void>> call(String uid, Role updateRole) {
    return repository.updateRole(uid, updateRole);
  }
}
