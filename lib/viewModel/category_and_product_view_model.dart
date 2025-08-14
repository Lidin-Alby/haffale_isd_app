import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/product_category.dart';

enum CategoryAndProductSaveStatus { initial, saving, success, error }

class CategoryAndProductSaveState<T> {
  final CategoryAndProductSaveStatus status;
  final String? error;

  CategoryAndProductSaveState({required this.status, this.error});

  factory CategoryAndProductSaveState.initial() =>
      CategoryAndProductSaveState(status: CategoryAndProductSaveStatus.initial);
  factory CategoryAndProductSaveState.saving() =>
      CategoryAndProductSaveState(status: CategoryAndProductSaveStatus.saving);
  factory CategoryAndProductSaveState.success() =>
      CategoryAndProductSaveState(status: CategoryAndProductSaveStatus.success);
  factory CategoryAndProductSaveState.error(String message) =>
      CategoryAndProductSaveState(
        status: CategoryAndProductSaveStatus.error,
        error: message,
      );
}

class CategoryAndProductViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ValueNotifier<CategoryAndProductSaveState>
  categoryAndProductSaveListenable = ValueNotifier(
    CategoryAndProductSaveState.initial(),
  );

  Future<List<ProductCategory>> getCategoriesAndProducts(
    String incentiveTitle,
  ) async {
    var data =
        await _firestore
            .collection('incentives')
            .doc(incentiveTitle)
            .collection('categories')
            .get();

    return data.docs.map((e) => ProductCategory.fromJson(e.data())).toList();
  }

  Future saveCategory(
    String incentiveTitle,
    ProductCategory productCategory,
    bool update,
  ) async {
    categoryAndProductSaveListenable.value =
        CategoryAndProductSaveState.saving();
    try {
      await _firestore
          .collection('incentives')
          .doc(incentiveTitle)
          .collection('categories')
          .doc(productCategory.category)
          .set(productCategory.toJson(), SetOptions(merge: !update));
      categoryAndProductSaveListenable.value =
          CategoryAndProductSaveState.success();
    } catch (e) {
      CategoryAndProductSaveState.error(e.toString());
    }
  }
}
