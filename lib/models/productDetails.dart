import 'package:cloud_firestore/cloud_firestore.dart';

class ProductDetails {
  // final String productName;
  final double incentiveAmt;
  final double comboAmt;
  final double agingAmt;

  ProductDetails({
    required this.incentiveAmt,
    required this.comboAmt,
    required this.agingAmt,
  });

  factory ProductDetails.fromJson(json) {
    return ProductDetails(
      // productName: json['productName'],
      incentiveAmt: (json['incentiveAmt'] as num).toDouble(),
      comboAmt: (json['comboAmt'] as num).toDouble(),
      agingAmt: (json['agingAmt'] as num).toDouble(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      // 'productName': productName,
      'incentiveAmt': incentiveAmt,
      'comboAmt': comboAmt,
      'agingAmt': agingAmt,
      'modified': FieldValue.serverTimestamp(),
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
