import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class AddCategory {
  final IncentiveRepository repository;

  AddCategory(this.repository);

  Future<Result<Category>> call(String incentiveId, Category newCategory) {
    return repository.addCategory(incentiveId, newCategory);
  }
}
