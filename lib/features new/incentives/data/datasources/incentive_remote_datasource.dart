import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/incentives/data/models/category_model.dart';
import 'package:isd_application/features%20new/incentives/data/models/incentive_model.dart';
import 'package:isd_application/features%20new/incentives/data/models/product_model.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/parse_categories_from_csv.dart';

abstract class IncentiveRemoteDatasource {
  Future<List<IncentiveModel>> getIncentives();
  Future<List<CategoryModel>> getCategories(String incentiveId);
  Future<List<ProductModel>> getProducts(String incentiveId, String categoryId);
  Future<IncentiveModel> addIncentive(IncentiveModel newIncentive);
  Future<CategoryModel> addCategory(
    String incentiveId,
    CategoryModel newCategory,
  );
  Future<ProductModel> addProduct(
    String incentiveId,
    String categoryId,
    ProductModel newProduct,
  );
  Future<ProductModel> editProduct(
    String incentiveId,
    String categoryId,
    ProductModel product,
  );
  Future<void> saveCategoriesAndProducts(
    List<ParsedCategory> data,
    String incentiveId,
  );
}

class IncentiveRemoteDatasourrceImpl implements IncentiveRemoteDatasource {
  final FirebaseFirestore firestore;

  IncentiveRemoteDatasourrceImpl({required this.firestore});

  Future<List<T>> _fetchCollectionWithSubcollectionCounts<T>({
    required CollectionReference<Map<String, dynamic>> collectionRef,
    required String subcollectionName,
    required T Function(Map data, int counts) fromSnapshotJson,
  }) async {
    try {
      final parentSnapshot = await collectionRef.get();
      final docs = parentSnapshot.docs;
      if (docs.isEmpty) return [];

      final countFutures =
          docs
              .map(
                (doc) =>
                    doc.reference.collection(subcollectionName).count().get(),
              )
              .toList();
      final aggregateCounts = await Future.wait(countFutures);
      final List<T> models = [];
      for (int i = 0; i < docs.length; i++) {
        final data = docs[i].data();
        final subcollectionCount = aggregateCounts[i].count ?? 0;
        models.add(fromSnapshotJson(data, subcollectionCount));
      }
      return models;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<IncentiveModel>> getIncentives() async {
    return _fetchCollectionWithSubcollectionCounts(
      collectionRef: firestore.collection('incentives'),
      subcollectionName: 'categories',
      fromSnapshotJson: (data, counts) => IncentiveModel.fromJson(data, counts),
    );
  }

  @override
  Future<List<CategoryModel>> getCategories(String incentiveId) async {
    return _fetchCollectionWithSubcollectionCounts(
      collectionRef: firestore
          .collection('incentives')
          .doc(incentiveId)
          .collection('categories'),
      subcollectionName: 'products',
      fromSnapshotJson: (data, counts) => CategoryModel.fromJson(data, counts),
    );
  }

  @override
  Future<List<ProductModel>> getProducts(
    String incentiveId,
    String categoryId,
  ) async {
    try {
      final categoryRef = firestore
          .collection('incentives')
          .doc(incentiveId)
          .collection('categories')
          .doc(categoryId);

      final productSnapshot = await categoryRef.collection('products').get();
      final docs = productSnapshot.docs;
      return docs.map((doc) => ProductModel.fromJson(doc.data())).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CategoryModel> addCategory(
    String incentiveId,
    CategoryModel newCategory,
  ) async {
    try {
      final docRef = firestore
          .collection('incentives')
          .doc(incentiveId)
          .collection('categories')
          .doc(newCategory.name);
      final model = newCategory.copyWith(id: docRef.id);
      await docRef.set(model.toJson());
      return model;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<IncentiveModel> addIncentive(IncentiveModel newIncentive) async {
    try {
      final docRef = firestore.collection('incentives').doc();
      final model = newIncentive.copyWith(id: docRef.id);
      await docRef.set(model.toJson());
      return model;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ProductModel> addProduct(
    String incentiveId,
    String categoryId,
    ProductModel newProduct,
  ) async {
    try {
      final docRef = firestore
          .collection('incentives')
          .doc(incentiveId)
          .collection('categories')
          .doc(categoryId)
          .collection('products')
          .doc(newProduct.name);
      final model = newProduct.copyWith(id: docRef.id);
      await docRef.set(model.toJson());
      return model;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ProductModel> editProduct(
    String incentiveId,
    String categoryId,
    ProductModel product,
  ) async {
    try {
      final docRef = firestore
          .collection('incentives')
          .doc(incentiveId)
          .collection('categories')
          .doc(categoryId)
          .collection('products')
          .doc(product.id);
      await docRef.set(product.toJson());
      return product;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> saveCategoriesAndProducts(
    List<ParsedCategory> data,
    String incentiveId,
  ) async {
    try {
      final batch = firestore.batch();
      for (var d in data) {
        final categoryRef = firestore
            .collection('incentives')
            .doc(incentiveId)
            .collection('categories')
            .doc(d.category.name);
        final model = CategoryModel.fromEntity(
          d.category.copyWith(id: categoryRef.id),
        );
        batch.set(categoryRef, model.toJson(), SetOptions(merge: true));
        for (final product in d.products) {
          final productRef = categoryRef
              .collection('products')
              .doc(product.name);
          final productModel = ProductModel.fromEntity(
            product.copyWith(id: productRef.id),
          );
          batch.set(productRef, productModel.toJson(), SetOptions(merge: true));
        }
      }
      await batch.commit();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
