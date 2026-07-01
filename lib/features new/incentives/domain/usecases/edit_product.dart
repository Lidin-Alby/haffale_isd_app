import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class EditProduct {
  final IncentiveRepository repository;

  EditProduct(this.repository);
  Future<Result<Product>> call(
    String incentiveId,
    String categoryId,
    Product product,
  ) {
    return repository.editProduct(incentiveId, categoryId, product);
  }
}
