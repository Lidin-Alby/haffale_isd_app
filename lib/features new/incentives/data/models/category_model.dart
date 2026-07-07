import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';

class CategoryModel extends Category {
  CategoryModel({super.productCount, required super.name, required super.id});

  factory CategoryModel.fromJson(json, int productCount) {
    return CategoryModel(
      productCount: productCount,
      // productCount: json['productCount'] ?? 0,
      name: json['name'] ?? '',
      id: json['id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'modified': FieldValue.serverTimestamp(),
      'productCount': productCount,
    };
  }

  factory CategoryModel.fromEntity(Category category) {
    return CategoryModel(
      name: category.name,
      id: category.id,
      productCount: category.productCount,
    );
  }

  @override
  CategoryModel copyWith({String? name, String? id, int? productCount}) {
    return CategoryModel(
      name: name ?? this.name,
      id: id ?? this.id,
      productCount: productCount ?? this.productCount,
    );
  }
}
