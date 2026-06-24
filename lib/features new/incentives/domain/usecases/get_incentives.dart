import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';

import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class GetIncentives {
  final IncentiveRepository incentiveRepository;

  GetIncentives(this.incentiveRepository);
  Future<Result<List<Incentive>>> call() {
    return incentiveRepository.getIncentives();
  }
}
