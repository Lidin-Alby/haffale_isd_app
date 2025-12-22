import 'package:isd_application/widgets/item_widget.dart';

class SoldProduct {
  String productName;
  double incentiveAmt;
  String categoryName;
  int qty;
  int value;
  IncentiveType incentiveType;

  SoldProduct({
    this.incentiveType = IncentiveType.individual,
    required this.productName,
    required this.incentiveAmt,
    required this.categoryName,
    required this.qty,
    required this.value,
  });
  factory SoldProduct.fromJson(json) {
    return SoldProduct(
      categoryName: json['categoryName'],
      productName: json['productName'],
      incentiveAmt: json['incentiveAmt'].toDouble(),

      qty: json['qty'],
      value: json['value'] ?? 0,
    );
  }
  Map toMap() {
    return {
      'categoryName': categoryName,
      'productName': productName,
      'qty': qty,
      'incentiveAmt': incentiveAmt,

      'value': value,
    };
  }
}
