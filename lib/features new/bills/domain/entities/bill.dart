import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';

class Bill {
  final String invoiceId;
  final List<SoldProduct> soldProducts;
  final DateTime soldDate;
  final bool isPaid;

  final DateTime? uploadDate;
  final String? invoiceUrl;
  final String? fileName;
  final int billStatus; // 1=approve, 0=rejected , -1=revokde/nothing
  final String? remarks;
  final String? approvedBy;
  final double totalBillIncentive;
  final double totalSaleValue;
  final bool forSpot;
  final String? spotName;

  Bill({
    this.fileName,
    required this.invoiceId,
    required this.soldProducts,
    required this.soldDate,
    this.invoiceUrl,
    this.isPaid = false,
    this.billStatus = -1,
    this.remarks,
    this.uploadDate,
    this.approvedBy,
    this.totalBillIncentive = 0,
    this.forSpot = false,
    this.spotName,
    this.totalSaleValue = 0,
  });
}
