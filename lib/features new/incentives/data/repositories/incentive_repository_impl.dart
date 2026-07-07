import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/data/models/category_model.dart';
import 'package:isd_application/features%20new/incentives/data/models/incentive_model.dart';
import 'package:isd_application/features%20new/incentives/data/models/product_model.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/data/datasources/incentive_remote_datasource.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/parse_categories_from_csv.dart';

class IncentiveRepositoryImpl implements IncentiveRepository {
  final IncentiveRemoteDatasource remoteDatasource;

  IncentiveRepositoryImpl({required this.remoteDatasource});
  @override
  Future<Result<List<Incentive>>> getIncentives() async {
    try {
      final incentives = await remoteDatasource.getIncentives();
      return Success(incentives);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<List<Category>>> getCategories(String incentiveId) async {
    try {
      final categories = await remoteDatasource.getCategories(incentiveId);
      return Success(categories);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<List<Product>>> getProducts(
    String incentiveId,
    String categoryId,
  ) async {
    try {
      final products = await remoteDatasource.getProducts(
        incentiveId,
        categoryId,
      );
      return Success(products);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Incentive>> addIncentive(Incentive newIncentive) async {
    try {
      final incentiveModel = IncentiveModel.fromEntity(newIncentive);
      final newModel = await remoteDatasource.addIncentive(incentiveModel);
      return Success(newModel);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Category>> addCategory(
    String incentiveId,
    Category newCategory,
  ) async {
    try {
      final categoryModel = CategoryModel.fromEntity(newCategory);
      final newModel = await remoteDatasource.addCategory(
        incentiveId,
        categoryModel,
      );
      return Success(newModel);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Product>> addProduct(
    String incentiveId,
    String categoryId,
    Product newProduct,
  ) async {
    try {
      final productModel = ProductModel.fromEntity(newProduct);
      final newModel = await remoteDatasource.addProduct(
        incentiveId,
        categoryId,
        productModel,
      );
      return Success(newModel);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Product>> editProduct(
    String incentiveId,
    String categoryId,
    Product product,
  ) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      final newModel = await remoteDatasource.editProduct(
        incentiveId,
        categoryId,
        productModel,
      );
      return Success(newModel);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> addCategoryBundle(
    List<ParsedCategory> data,
    String incentiveId,
  ) async {
    try {
      await remoteDatasource.saveCategoriesAndProducts(data, incentiveId);
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
