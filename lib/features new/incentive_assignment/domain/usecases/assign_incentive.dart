import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/repositories/assign_incentive_repository.dart';

class AssignIncentive {
  final AssignIncentiveRepository repository;

  AssignIncentive(this.repository);
  Future<Result<String>> call(
    List<String> uids,
    String incentiveId,
    String incentiveName,
  ) {
    return repository.assignIncentive(uids, incentiveId, incentiveName);
  }
}
