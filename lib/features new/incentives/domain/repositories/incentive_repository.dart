import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/parse_categories_from_csv.dart';

abstract class IncentiveRepository {
  Future<Result<List<Incentive>>> getIncentives();
  Future<Result<List<Category>>> getCategories(String incentiveId);
  Future<Result<List<Product>>> getProducts(
    String incentiveId,
    String categoryId,
  );
  Future<Result<Incentive>> addIncentive(Incentive newIncentive);
  Future<Result<Category>> addCategory(
    String incentiveId,
    Category newCategory,
  );

  Future<Result<Product>> addProduct(
    String incentiveId,
    String categoryId,
    Product newProduct,
  );
  Future<Result<Product>> editProduct(
    String incentiveId,
    String categoryId,
    Product newProduct,
  );
  Future<Result<void>> addCategoryBundle(
    List<ParsedCategory> data,
    String incentiveId,
  );
}
