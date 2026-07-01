import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class AddIncentive {
  final IncentiveRepository repository;

  AddIncentive(this.repository);
  Future<Result<Incentive>> call(Incentive newIncentive) {
    return repository.addIncentive(newIncentive);
  }
}
