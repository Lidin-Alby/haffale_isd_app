class SoldProduct {
  final String productName;
  final int qty;
  final DateTime soldDate;
  final double incentiveAmt;
  String invoice;

  SoldProduct({
    required this.incentiveAmt,
    required this.productName,
    required this.soldDate,
    required this.invoice,
    required this.qty,
  });
  factory SoldProduct.fromJson(json) {
    return SoldProduct(
      productName: json['productName'],
      soldDate: DateTime.parse(json['soldDate']),
      invoice: json['invoice'],
      qty: json['qty'],
      incentiveAmt: json['incentiveAmt'],
    );
  }

  Map toJson() {
    return {
      'productName': productName,
      'soldDate': soldDate.toString(),
      'incentiveAmt': incentiveAmt,
      // 'uploadDate': FieldValue.serverTimestamp(),
      'invoice': invoice,
      'qty': qty,
    };
  }
}
