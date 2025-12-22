import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/product.dart';

class Category {
  final String categoryName;
  final List<Product> products;

  Category({required this.categoryName, required this.products});
  factory Category.fromJson(json) {
    Map items = json['products'];
    List<Product> products =
        items.entries.map((e) => Product.fromJson(e)).toList();

    return Category(categoryName: json['category'], products: products);
  }

  Map<String, dynamic> toJson() {
    return {
      'modified': FieldValue.serverTimestamp(),
      'category': categoryName,
      'products': Map.fromEntries(
        products.map((e) => MapEntry(e.productName, e.toJson())),
      ),
    };
  }
}
