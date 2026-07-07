import 'dart:typed_data';

import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';

abstract class BillRepository {
  Future<Result<List<Bill>>> getBills(String uid);
  Future<Result<Bill>> getBillDetails(String uid, String invoiceId);
  Future<Result<Bill>> addBill(
    String uid,
    Uint8List invoiceBytes,
    String filename,
    Bill newBill,
    Function(double progress) onProgress,
  );
  Future<Result<void>> deleteBill(
    String uid,
    String invoiceId,
    String invoiceUrl,
  );
  Future<Result<void>> updateBillStatus(
    String uid,
    String invoiceId,
    BillStatus newStatus,
    String? remarks,
  );
}
