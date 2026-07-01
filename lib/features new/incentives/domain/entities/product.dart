class Product {
  final String id;
  final String name;
  final double defaultAmt;
  final double comboAmt;
  final double agingAmt;

  Product({
    required this.name,
    required this.defaultAmt,
    required this.comboAmt,
    required this.agingAmt,
    required this.id,
  });
  Product copyWith({
    String? id,
    String? name,
    double? defaultAmt,
    double? comboAmt,
    double? agingAmt,
  }) {
    return Product(
      name: name ?? this.name,
      defaultAmt: defaultAmt ?? this.defaultAmt,
      comboAmt: comboAmt ?? this.comboAmt,
      agingAmt: agingAmt ?? this.agingAmt,
      id: id ?? this.id,
    );
  }
}
