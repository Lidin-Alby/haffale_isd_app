import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';

class DeleteBill {
  final BillRepository repository;

  DeleteBill(this.repository);
  Future<Result<void>> call(String uid, String invoiceId, String invoiceUrl) {
    return repository.deleteBill(uid, invoiceId, invoiceUrl);
  }
}
