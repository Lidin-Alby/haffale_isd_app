import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/shared/entities/my_user.dart';

abstract class UserManagementRepository {
  Future<Result<List<MyUser>>> getAllUsers();
  Future<Result<void>> updateRole(String uid, Role updateRole);
}
