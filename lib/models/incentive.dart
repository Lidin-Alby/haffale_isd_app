import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/product.dart';

class Incentive {
  final String incentiveTitle;
  final List<Product> products;

  Incentive({required this.incentiveTitle, required this.products});

  factory Incentive.fromJson(json) {
    var productList = json['products'] as List;
    List<Product> parsedProducts =
        productList.map((e) => Product.fromJson(e)).toList();
    return Incentive(
      incentiveTitle: json['incentiveTitle'],
      products: parsedProducts,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'incentiveTitle': incentiveTitle,
      'products': products.map((product) => product.toJson()).toList(),
      'modified': FieldValue.serverTimestamp(),
    };
  }
}
