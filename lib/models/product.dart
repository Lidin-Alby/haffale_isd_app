import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String productName;
  final double incentiveAmt;

  Product({required this.productName, required this.incentiveAmt});

  factory Product.fromJson(json) {
    return Product(
      productName: json['productName'],
      incentiveAmt: json['incentiveAmt'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'productName': productName,
      'incentiveAmt': incentiveAmt,
      // 'createdAt': FieldValue.serverTimestamp(),
    };
  }
}

enum ProductSaveStatus { initial, loading, success, error }

class ProductDataState<T> {
  final ProductSaveStatus status;
  final T? data;
  final String? error;

  ProductDataState({required this.status, this.data, this.error});

  factory ProductDataState.initial() =>
      ProductDataState(status: ProductSaveStatus.initial);
  factory ProductDataState.loading() =>
      ProductDataState(status: ProductSaveStatus.loading);
  factory ProductDataState.success(T data) =>
      ProductDataState(status: ProductSaveStatus.success, data: data);
  factory ProductDataState.error(String message) =>
      ProductDataState(status: ProductSaveStatus.error, error: message);
}
