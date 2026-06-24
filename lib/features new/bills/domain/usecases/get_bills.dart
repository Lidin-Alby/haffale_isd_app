import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';

class GetBills {
  final BillRepository repository;

  GetBills(this.repository);
  Future<Result<List<Bill>>> call(String uid) {
    return repository.getBills(uid);
  }
}
