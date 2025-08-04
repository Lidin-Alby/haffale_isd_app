import 'package:cloud_firestore/cloud_firestore.dart';

class SoldProduct {
  final String? id;
  final String productName;
  final int qty;
  final DateTime soldDate;
  final double incentiveAmt;
  bool isPaid;
  final DateTime? uploadDate;
  String? invoiceUrl;
  String? fileName;

  SoldProduct({
    this.fileName,
    this.id,
    required this.incentiveAmt,
    required this.productName,
    required this.soldDate,
    this.invoiceUrl,
    required this.qty,
    required this.isPaid,
    this.uploadDate,
  });
  factory SoldProduct.fromJson(json, String id) {
    return SoldProduct(
      id: id,
      productName: json['productName'],
      soldDate: DateTime.parse(json['soldDate']),
      invoiceUrl: json['invoiceUrl'],
      qty: json['qty'],
      incentiveAmt: json['incentiveAmt'].toDouble(),
      isPaid: json['isPaid'] ?? false,
      uploadDate: (json['uploadDate'] as Timestamp).toDate(),
      fileName: json['fileName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productName': productName,
      'soldDate': soldDate.toString(),
      'incentiveAmt': incentiveAmt,
      'invoiceUrl': invoiceUrl,
      'fileName': fileName,
      'qty': qty,
      'isPaid': isPaid,
      'uploadDate': FieldValue.serverTimestamp(),
    };
  }
}
