import 'package:isd_application/models/product.dart';

class SelledProduct {
  final String product;
  final int qty;
  final DateTime date;
  final String invoice;

  SelledProduct(
    this.date,
    this.invoice, {
    required this.product,
    required this.qty,
  });
}
