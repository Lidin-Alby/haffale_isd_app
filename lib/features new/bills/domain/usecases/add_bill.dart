import 'dart:typed_data';

import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';

class AddBill {
  final BillRepository repository;

  AddBill(this.repository);
  Future<Result<Bill>> call(
    String uid,
    Uint8List invoiceBytes,
    String filename,
    Bill newBill,
    Function(double progress) onProgress,
  ) {
    return repository.addBill(uid, invoiceBytes, filename, newBill, onProgress);
  }
}
