import 'package:flutter/widgets.dart';
import 'package:isd_application/features%20new/bills/domain/enums/incentive_type.dart';

class SoldProduct {
  final String id;
  final String productName;
  final double incentiveAmt;
  final String categoryName;
  final int qty;
  final double value;
  final IncentiveType incentiveType;

  SoldProduct({
    String? id,
    this.incentiveType = IncentiveType.defaultAmt,
    required this.productName,
    required this.incentiveAmt,
    required this.categoryName,
    required this.qty,
    required this.value,
  }) : id = id ?? UniqueKey().toString();
  SoldProduct copyWith({
    String? id,
    String? productName,
    double? incentiveAmt,
    String? categoryName,
    int? qty,
    double? value,
    IncentiveType? incentiveType,
  }) {
    return SoldProduct(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      incentiveAmt: incentiveAmt ?? this.incentiveAmt,
      categoryName: categoryName ?? this.categoryName,
      qty: qty ?? this.qty,
      value: value ?? this.value,
      incentiveType: incentiveType ?? this.incentiveType,
    );
  }
}
