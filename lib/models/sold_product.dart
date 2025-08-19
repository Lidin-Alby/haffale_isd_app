class SoldProduct {
  final String productName;
  final double incentiveAmt;

  final int qty;

  SoldProduct({
    required this.productName,
    required this.incentiveAmt,
    required this.qty,
  });
  factory SoldProduct.fromJson(json) {
    return SoldProduct(
      productName: json['productName'],
      incentiveAmt: json['incentiveAmt'].toDouble(),
      qty: json['qty'],
    );
  }
  Map toMap() {
    return {
      'productName': productName,
      'qty': qty,
      'incentiveAmt': incentiveAmt,
    };
  }
}
