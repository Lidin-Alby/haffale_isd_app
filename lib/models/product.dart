class Product {
  String? uid;
  final String productName;
  final double incentiveAmt;
  final double comboAmt;
  final double agingAmt;

  Product({
    this.uid,
    required this.productName,
    required this.incentiveAmt,
    required this.comboAmt,
    required this.agingAmt,
  }) {
    uid = DateTime.now().microsecondsSinceEpoch.toString();
  }
  factory Product.fromJson(MapEntry mapEntry) {
    var values = mapEntry.value;
    return Product(
      // uid: DateTime.now().microsecondsSinceEpoch.toString(),
      productName: mapEntry.key,
      incentiveAmt: (values['incentiveAmt'] as num).toDouble(),
      comboAmt: (values['comboAmt'] as num).toDouble(),
      agingAmt: (values['agingAmt'] as num).toDouble(),
    );
  }

  Map toJson() {
    return {
      'agingAmt': agingAmt,
      'incentiveAmt': incentiveAmt,
      'comboAmt': comboAmt,
    };
  }
}
