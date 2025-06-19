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
  Map toJson() {
    return {'productName': productName, 'incentiveAmt': incentiveAmt};
  }
}
