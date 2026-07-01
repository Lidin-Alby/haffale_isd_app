import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.name,
    required super.defaultAmt,
    required super.comboAmt,
    required super.agingAmt,
    required super.id,
  });

  factory ProductModel.fromJson(json) {
    return ProductModel(
      name: json['name'],
      defaultAmt: json['defaultAmt'],
      comboAmt: json['comboAmt'],
      agingAmt: json['agingAmt'],
      id: json['id'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'defaultAmt': defaultAmt,
      'comboAmt': comboAmt,
      'agingAmt': agingAmt,
      'modified': FieldValue.serverTimestamp(),
      'id': id,
    };
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      name: product.name,
      defaultAmt: product.defaultAmt,
      comboAmt: product.comboAmt,
      agingAmt: product.agingAmt,
      id: product.id,
    );
  }

  @override
  ProductModel copyWith({
    String? id,
    String? name,
    double? defaultAmt,
    double? comboAmt,
    double? agingAmt,
  }) {
    return ProductModel(
      name: name ?? this.name,
      defaultAmt: defaultAmt ?? this.defaultAmt,
      comboAmt: comboAmt ?? this.comboAmt,
      agingAmt: agingAmt ?? this.agingAmt,
      id: id ?? this.id,
    );
  }
}
