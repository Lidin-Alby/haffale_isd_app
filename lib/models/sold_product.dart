import 'package:cloud_firestore/cloud_firestore.dart';

class SoldProduct {
  final String productName;
  final int qty;
  final DateTime date;
  final String invoice;

  SoldProduct({
    required this.productName,
    required this.date,
    required this.invoice,
    required this.qty,
  });
  factory SoldProduct.fromJson(json) {
    return SoldProduct(
      productName: json['productName'],
      date: json['date'],
      invoice: json['invoice'],
      qty: json['qty'],
    );
  }

  Map toJson() {
    return {
      'productName': productName,
      'date': FieldValue.serverTimestamp(),
      'invoice': invoice,
      'qty': qty,
    };
  }
}
