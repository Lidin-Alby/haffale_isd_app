import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/features%20new/bills/data/models/sold_product_model.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';

class BillModel extends Bill {
  BillModel({
    required super.invoiceId,
    required super.soldProducts,
    required super.soldDate,
    super.fileName,
    super.invoiceUrl,
    super.billStatus,
    super.remarks,
    super.uploadDate,
    super.approvedBy,
    super.totalBillIncentive,
    super.totalSaleValue,
    required super.forSpot,
    required super.spotName,
    super.transactionId,
  });

  factory BillModel.fromJson(json) {
    List soldProducts = json['soldProducts'] ?? [];
    return BillModel(
      invoiceId: Uri.decodeComponent(json['invoiceId'] ?? ''),
      soldDate: (json['soldDate'] as Timestamp).toDate(),
      soldProducts:
          soldProducts.map((e) => SoldProductModel.fromJson(e)).toList(),
      invoiceUrl: json['invoiceUrl'],
      // isPaid: json['isPaid'],
      uploadDate: (json['uploadDate'] as Timestamp).toDate(),
      fileName: json['fileName'],
      billStatus: BillStatus.values.byName(json['billStatus']),
      remarks: json['remarks'],
      approvedBy: json['approvedBy'],
      forSpot: json['forSpot'],
      spotName: json['spotName'],
      totalBillIncentive: (json['totalBillIncentive'] as num?)?.toDouble() ?? 0,
      totalSaleValue: (json['totalSaleValue'] as num?)?.toDouble() ?? 0,
      transactionId: json['transactionId'],
    );
  }

  Map<String, dynamic> toJson() {
    double incentive = 0;
    double value = 0;
    final products = [];
    for (var i in soldProducts) {
      incentive += i.incentiveAmt * i.qty;
      value += i.value;
      products.add(SoldProductModel.fromEntity(i).toJson());
    }
    return {
      'invoiceId': Uri.encodeComponent(invoiceId),
      'soldProducts': products,
      'soldDate': soldDate,
      'invoiceUrl': invoiceUrl,
      'fileName': fileName,
      // 'isPaid': isPaid,
      'uploadDate': FieldValue.serverTimestamp(),
      'billStatus': billStatus.name,
      'remarks': remarks,
      'spotName': spotName,
      'forSpot': forSpot,
      'totalBillIncentive': incentive.toDouble(),
      'totalSaleValue': value.toDouble(),
      'transactionId': transactionId,
    };
  }

  factory BillModel.fromEntity(Bill bill) {
    return BillModel(
      invoiceId: bill.invoiceId,
      soldProducts: bill.soldProducts,
      soldDate: bill.soldDate,
      approvedBy: bill.approvedBy,
      billStatus: bill.billStatus,
      fileName: bill.fileName,
      invoiceUrl: bill.invoiceUrl,
      // isPaid: bill.isPaid,
      remarks: bill.remarks,
      totalBillIncentive: bill.totalBillIncentive,
      uploadDate: bill.uploadDate,
      forSpot: bill.forSpot,
      spotName: bill.spotName,
      totalSaleValue: bill.totalSaleValue,
      transactionId: bill.transactionId,
    );
  }

  Bill toEntity(BillModel bill) {
    return Bill(
      invoiceId: invoiceId,
      soldProducts: soldProducts,
      soldDate: soldDate,
      approvedBy: bill.approvedBy,
      billStatus: bill.billStatus,
      fileName: bill.fileName,
      forSpot: bill.forSpot,
      invoiceUrl: bill.invoiceUrl,
      // isPaid: bill.isPaid,
      remarks: bill.remarks,
      spotName: bill.spotName,
      totalBillIncentive: bill.totalBillIncentive,
      totalSaleValue: bill.totalSaleValue,
      uploadDate: bill.uploadDate,
      transactionId: bill.transactionId,
    );
  }

  @override
  BillModel copyWith({
    String? invoiceId,
    List<SoldProduct>? soldProducts,
    DateTime? soldDate,
    bool? isPaid,
    DateTime? uploadDate,
    String? invoiceUrl,
    String? fileName,
    BillStatus? billStatus,
    String? remarks,
    String? approvedBy,
    double? totalBillIncentive,
    bool? forSpot,
    String? spotName,
    double? totalSaleValue,
    String? transactionId,
  }) {
    return BillModel(
      invoiceId: invoiceId ?? this.invoiceId,
      soldProducts: soldProducts ?? this.soldProducts,
      soldDate: soldDate ?? this.soldDate,
      approvedBy: approvedBy ?? this.approvedBy,
      billStatus: billStatus ?? this.billStatus,
      fileName: fileName ?? this.fileName,
      invoiceUrl: invoiceUrl ?? this.invoiceUrl,
      // isPaid: isPaid ?? this.isPaid,
      remarks: remarks ?? this.remarks,
      totalBillIncentive: totalBillIncentive ?? this.totalBillIncentive,
      uploadDate: uploadDate ?? this.uploadDate,
      forSpot: forSpot ?? this.forSpot,
      spotName: spotName ?? this.spotName,
      totalSaleValue: totalSaleValue ?? this.totalSaleValue,
      transactionId: transactionId ?? this.transactionId,
    );
  }
}
