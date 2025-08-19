import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/sold_product.dart';

class Bill {
  final String invoiceId;
  List<SoldProduct> soldProducts;
  final DateTime soldDate;
  bool isPaid;
  final DateTime? uploadDate;
  String? invoiceUrl;
  String? fileName;

  Bill({
    this.fileName,
    required this.invoiceId,
    required this.soldProducts,
    required this.soldDate,
    this.invoiceUrl,
    required this.isPaid,
    this.uploadDate,
  });
  factory Bill.fromJson(json, String invoiceId) {
    List soldProducts = json['soldProducts'] ?? [];
    return Bill(
      invoiceId: invoiceId,
      soldDate: DateTime.parse(json['soldDate']),
      soldProducts: soldProducts.map((e) => SoldProduct.fromJson(e)).toList(),
      invoiceUrl: json['invoiceUrl'],
      isPaid: json['isPaid'] ?? false,
      uploadDate: (json['uploadDate'] as Timestamp).toDate(),
      fileName: json['fileName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'invoiceId': invoiceId,
      'soldProducts': soldProducts.map((e) => e.toMap()),
      'soldDate': soldDate.toString(),
      'invoiceUrl': invoiceUrl,
      'fileName': fileName,
      'isPaid': isPaid,
      'uploadDate': FieldValue.serverTimestamp(),
    };
  }
}
