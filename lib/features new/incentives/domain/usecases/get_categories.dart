import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class GetCategories {
  final IncentiveRepository incentiveRepository;

  GetCategories(this.incentiveRepository);

  Future<Result<List<Category>>> call(String incentiveId) {
    return incentiveRepository.getCategories(incentiveId);
  }
}
