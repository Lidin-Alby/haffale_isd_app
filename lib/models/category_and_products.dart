import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/productDetails.dart';

class CategoryAndProducts {
  final String category;
  final Map<String, ProductDetails> products;

  CategoryAndProducts({required this.category, required this.products});

  factory CategoryAndProducts.fromJson(json) {
    Map productsData = json['products'];

    Map<String, ProductDetails> convertedProducts = productsData.map((
      key,
      value,
    ) {
      return MapEntry(key, ProductDetails.fromJson(value));
    });

    return CategoryAndProducts(
      category: json['category'],
      products: convertedProducts,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'products': products.map((key, value) => MapEntry(key, value.toJson())),
      'modified': FieldValue.serverTimestamp(),
    };
  }
}
