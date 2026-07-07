import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';

class UpdateBillStatus {
  final BillRepository repository;

  UpdateBillStatus(this.repository);
  Future<Result<void>> call(
    String uid,
    String invoiceId,
    BillStatus newStatus,
    String? remarks,
  ) {
    return repository.updateBillStatus(uid, invoiceId, newStatus, remarks);
  }
}
