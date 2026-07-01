import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';

class GetProducts {
  final IncentiveRepository repository;

  GetProducts(this.repository);
  Future<Result<List<Product>>> call({
    required String incentiveId,
    required String categoryId,
  }) {
    return repository.getProducts(incentiveId, categoryId);
  }
}
