class SoldProduct {
  final String productName;
  final double incentiveAmt;
  final double comboAmt;
  final double agingAmt;
  final String categoryName;

  final int qty;
  final int value;

  SoldProduct({
    required this.productName,
    required this.incentiveAmt,
    required this.comboAmt,
    required this.agingAmt,
    required this.categoryName,
    required this.qty,
    required this.value,
  });
  factory SoldProduct.fromJson(json) {
    return SoldProduct(
      categoryName: json['categoryName'],
      productName: json['productName'],
      incentiveAmt: json['incentiveAmt'].toDouble(),
      comboAmt: json['comboAmt'] ?? 0,
      agingAmt: json['agingAmt'] ?? 0,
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
      'comboAmt': comboAmt,
      'agingAmt': agingAmt,
      'value': value,
    };
  }
}
