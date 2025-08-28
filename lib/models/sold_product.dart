class SoldProduct {
  final String productName;
  final double incentiveAmt;
  final String categoryName;

  final int qty;

  SoldProduct({
    required this.productName,
    required this.incentiveAmt,
    required this.categoryName,
    required this.qty,
  });
  factory SoldProduct.fromJson(json) {
    return SoldProduct(
      categoryName: json['categoryName'],
      productName: json['productName'],
      incentiveAmt: json['incentiveAmt'].toDouble(),
      qty: json['qty'],
    );
  }
  Map toMap() {
    return {
      'categoryName': categoryName,
      'productName': productName,
      'qty': qty,
      'incentiveAmt': incentiveAmt,
    };
  }
}
