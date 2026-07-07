import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/parse_categories_from_csv.dart';

class AddCategoryBundle {
  final IncentiveRepository repository;

  AddCategoryBundle(this.repository);
  Future<Result<void>> call(List<ParsedCategory> data, String incentiveId) {
    return repository.addCategoryBundle(data, incentiveId);
  }
}
