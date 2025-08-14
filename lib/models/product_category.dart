import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/product.dart';

class ProductCategory {
  final String category;
  final Map<String, ProductDetails> products;

  ProductCategory({required this.category, required this.products});

  factory ProductCategory.fromJson(json) {
    Map productsData = json['products'];

    Map<String, ProductDetails> convertedProducts = productsData.map(
      (key, value) => MapEntry(key, ProductDetails.fromJson(value)),
    );

    return ProductCategory(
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
