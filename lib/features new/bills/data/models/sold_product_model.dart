import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';

class SoldProductModel extends SoldProduct {
  SoldProductModel({
    required super.productName,
    required super.incentiveAmt,
    required super.categoryName,
    required super.qty,
    required super.value,
    super.incentiveType,
  });
  factory SoldProductModel.fromJson(json) {
    return SoldProductModel(
      categoryName: json['categoryName'],
      productName: json['productName'],
      incentiveAmt: (json['incentiveAmt'] as num).toDouble(),

      qty: json['qty'],
      value: (json['value'] as num?)?.toDouble() ?? 0,
    );
  }
  Map toJson() {
    return {
      'categoryName': categoryName,
      'productName': productName,
      'qty': qty,
      'incentiveAmt': incentiveAmt,
      'value': value,
      'incentiveType': incentiveType.name,
    };
  }

  factory SoldProductModel.fromEntity(SoldProduct soldProduct) {
    return SoldProductModel(
      productName: soldProduct.productName,
      incentiveAmt: soldProduct.incentiveAmt,
      categoryName: soldProduct.categoryName,
      qty: soldProduct.qty,
      value: soldProduct.value,
      incentiveType: soldProduct.incentiveType,
    );
  }
}
