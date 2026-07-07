import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';

class PromoterDashboardStat {
  final double saleValue;
  final double allIncentiveAmt;
  final int pendingCount;
  final int rejectedCount;
  final int approvedCount;
  final int paidCount;
  // final int unPaidCount;
  final List<Bill> monthBills;

  PromoterDashboardStat({
    required this.saleValue,
    required this.allIncentiveAmt,
    required this.pendingCount,
    required this.rejectedCount,
    required this.approvedCount,
    required this.paidCount,
    required this.monthBills,
    // required this.unPaidCount,
  });
}
