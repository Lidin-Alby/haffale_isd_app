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
  int? billStatus; // 1=approve, 0=rejected , -1=revokde/nothing
  final String? remarks;
  String? approvedBy;
  double totalBillIncentive = 0;

  Bill({
    this.fileName,
    required this.invoiceId,
    required this.soldProducts,
    required this.soldDate,
    this.invoiceUrl,
    required this.isPaid,
    this.billStatus,
    this.remarks,
    this.uploadDate,
    this.approvedBy,
    this.totalBillIncentive = 0,
  });
  factory Bill.fromJson(DocumentSnapshot docsnap, String invoiceId) {
    Map json = docsnap.data() as Map<String, dynamic>;
    List soldProducts = json['soldProducts'] ?? [];
    return Bill(
      invoiceId: Uri.decodeComponent(invoiceId),
      soldDate: (json['soldDate'] as Timestamp).toDate(),
      soldProducts: soldProducts.map((e) => SoldProduct.fromJson(e)).toList(),
      invoiceUrl: json['invoiceUrl'],
      isPaid: json['isPaid'] ?? false,
      uploadDate: (json['uploadDate'] as Timestamp).toDate(),
      fileName: json['fileName'],
      billStatus: json['billStatus'] ?? -1,
      remarks: json['remarks'] ?? '',
      approvedBy: json['approvedBy'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'invoiceId': invoiceId,
      'soldProducts': soldProducts.map((e) => e.toMap()),
      'soldDate': soldDate,
      'invoiceUrl': invoiceUrl,
      'fileName': fileName,
      'isPaid': isPaid,
      'uploadDate': FieldValue.serverTimestamp(),
      'billStatus': billStatus ?? -1,
      'remarks': remarks ?? '',
    };
  }
}
