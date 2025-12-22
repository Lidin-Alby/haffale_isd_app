import 'package:isd_application/models/bill.dart';
import 'package:isd_application/service/stats_service.dart';

final _statsService = StatsService();

class Stats {
  double paid = 0;
  double unpaid = 0;
  int paidCount = 0;
  int unpaidCount = 0;
  int pendingCount = 0;
  double paidMonth = 0;
  double unpaidMonth = 0;
  int paidMonthCount = 0;
  int unpaidMonthCount = 0;
  int approvedMonthCount = 0;
  int rejectedMonthCount = 0;
  int billMonthCount = 0;
  int billCount = 0;
  double saleMonthValue = 0;

  Stats({
    this.paid = 0,
    this.unpaid = 0,
    this.paidCount = 0,
    this.unpaidCount = 0,
    this.pendingCount = 0,
    this.paidMonth = 0,
    this.unpaidMonth = 0,
    this.paidMonthCount = 0,
    this.unpaidMonthCount = 0,
    this.approvedMonthCount = 0,
    this.rejectedMonthCount = 0,
    this.billMonthCount = 0,
    this.billCount = 0,
    this.saleMonthValue = 0,
  });

  factory Stats.fromBills(List<Bill> bills, DateTime datetime) {
    int currentYear = datetime.year;
    int currentMonth = datetime.month;
    double paid = 0;
    double unpaid = 0;
    int paidCount = 0;
    int unpaidCount = 0;
    int pendingCount = 0;
    double paidMonth = 0;
    double unpaidMonth = 0;
    int paidMonthCount = 0;
    int unpaidMonthCount = 0;
    int approvedMonthCount = 0;
    int rejectedMonthCount = 0;
    int billMonthCount = 0;
    double saleMonthValue = 0;

    for (Bill bill in bills) {
      bill.totalBillIncentive = _statsService.getOneBillIncentiveAmt(
        bill.soldProducts,
      );

      if (bill.isPaid) {
        paid += _statsService.getOneBillIncentiveAmt(bill.soldProducts);
        paidCount++;
      } else {
        unpaid += _statsService.getOneBillIncentiveAmt(bill.soldProducts);
        unpaidCount++;
        if (bill.billStatus == -1) {
          pendingCount++;
        }
      }
      if (bill.soldDate.year == currentYear &&
          bill.soldDate.month == currentMonth) {
        billMonthCount++;
        saleMonthValue += _statsService.getSaleValue(bill.soldProducts);
        if (bill.isPaid) {
          paidMonth += _statsService.getOneBillIncentiveAmt(bill.soldProducts);

          paidMonthCount++;
        } else {
          unpaidMonth += _statsService.getOneBillIncentiveAmt(
            bill.soldProducts,
          );
          unpaidMonthCount++;
        }
        if (bill.billStatus == 0) {
          rejectedMonthCount++;
        }
        if (bill.billStatus == 1) {
          approvedMonthCount++;
        }
      }
    }
    return Stats(
      approvedMonthCount: approvedMonthCount,
      billMonthCount: billMonthCount,
      paid: paid,
      paidCount: paidCount,
      paidMonth: paidMonth,
      paidMonthCount: paidMonthCount,
      pendingCount: pendingCount,
      rejectedMonthCount: rejectedMonthCount,
      saleMonthValue: saleMonthValue,
      unpaid: unpaid,
      unpaidCount: unpaidCount,
      unpaidMonth: unpaidMonth,
      unpaidMonthCount: unpaidMonthCount,
      billCount: bills.length,
    );
  }
}
