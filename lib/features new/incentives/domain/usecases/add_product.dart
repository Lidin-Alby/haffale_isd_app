import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class AddProduct {
  final IncentiveRepository repository;

  AddProduct(this.repository);
  Future<Result<Product>> call(
    String incentiveId,
    String categoryId,
    Product newProduct,
  ) {
    return repository.addProduct(incentiveId, categoryId, newProduct);
  }
}
