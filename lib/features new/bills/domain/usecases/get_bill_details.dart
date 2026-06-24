import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';

class GetBillDetails {
  final BillRepository repository;

  GetBillDetails(this.repository);
  Future<Result<Bill>> call(String uid, String invoiceId) {
    return repository.getBillDetails(uid, invoiceId);
  }
}
