import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/product.dart';

class Incentive {
  final String incentiveTitle;
  final Map<String, ProductDetails> products;

  Incentive({required this.incentiveTitle, required this.products});

  factory Incentive.fromJson(json) {
    Map productsData = json['products'];

    Map<String, ProductDetails> convertedProducts = productsData.map(
      (key, value) => MapEntry(key, ProductDetails.fromJson(value)),
    );

    return Incentive(
      incentiveTitle: json['incentiveTitle'],
      products: convertedProducts,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'incentiveTitle': incentiveTitle,
      'products': products.map((key, value) => MapEntry(key, value.toJson())),
      'modified': FieldValue.serverTimestamp(),
    };
  }
}
