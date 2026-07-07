import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';

enum BillFilter {
  all(label: 'All', status: null),
  approved(label: 'Approved', status: BillStatus.approved),
  pending(label: 'Pending', status: BillStatus.pending),
  paid(label: 'Paid', status: BillStatus.paid),
  rejected(label: 'Rejected', status: BillStatus.rejected);

  final String label;
  final BillStatus? status;
  const BillFilter({required this.label, required this.status});
}
