import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';

class Bill {
  final String invoiceId;
  final List<SoldProduct> soldProducts;
  final DateTime soldDate;
  final DateTime? uploadDate;
  final String? invoiceUrl;
  final String? fileName;
  final BillStatus billStatus;
  final String? remarks;
  final String? approvedBy;
  final double totalBillIncentive;
  final double totalSaleValue;
  final bool forSpot;
  final String? spotName;
  final String? transactionId;

  Bill({
    this.fileName,
    required this.invoiceId,
    required this.soldProducts,
    required this.soldDate,
    this.invoiceUrl,
    this.billStatus = BillStatus.pending,
    this.remarks,
    this.uploadDate,
    this.approvedBy,
    this.totalBillIncentive = 0,
    this.forSpot = false,
    this.spotName,
    this.totalSaleValue = 0,
    this.transactionId,
  });
  Bill copyWith({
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
    return Bill(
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
