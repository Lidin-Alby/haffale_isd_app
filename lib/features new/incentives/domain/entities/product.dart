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
}
