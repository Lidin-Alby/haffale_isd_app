import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/product.dart';

class ProductViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ValueNotifier<ProductDataState<List<Product>>> productListenable =
      ValueNotifier(ProductDataState.initial());
  Future addProduct(Product product, String incentiveTitle) async {
    try {
      await _firestore
          .collection('incentives')
          .doc(incentiveTitle)
          .collection('products')
          .add(product.toJson());
    } catch (e) {
      ProductDataState.error(e.toString());
    }
  }
}
