import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/repositories/assign_incentive_repository.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class GetAllPromoters {
  final AssignIncentiveRepository repository;

  GetAllPromoters(this.repository);
  Future<Result<List<MyUser>>> call() {
    return repository.getAllPromoters();
  }
}
