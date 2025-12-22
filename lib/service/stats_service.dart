import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';

class StatsService {
  double getOneBillIncentiveAmt(List<SoldProduct> soldProducts) {
    double sum = soldProducts.fold(
      0,
      (total, soldProduct) =>
          total + (soldProduct.incentiveAmt * soldProduct.qty),
    );
    return sum;
  }

  double getSaleValue(List<SoldProduct> soldProducts) {
    double total = 0;
    for (SoldProduct product in soldProducts) {
      total += product.value;
    }

    return total;
  }

  double getTotalIncentivePaid(List<Bill> bills) {
    double paid = 0;
    for (Bill bill in bills) {
      if (bill.isPaid) {
        paid += getOneBillIncentiveAmt(bill.soldProducts);
      }
    }
    return paid;
  }

  double getTotalIncentiveUnpaid(List<Bill> bills) {
    double unpaid = 0;
    for (Bill bill in bills) {
      if (!bill.isPaid) {
        unpaid += getOneBillIncentiveAmt(bill.soldProducts);
      }
    }
    return unpaid;
  }

  getPaymentStats(List<Bill> bills) {
    double paid = 0;
    double unPaid = 0;
    int unpaidCount = 0;
    int paidCount = 0;
    int unapprovedCount = 0;

    for (Bill bill in bills) {
      if (bill.billStatus == -1) {
        unapprovedCount++;
      }
      if (bill.isPaid) {
        paidCount++;
        paid += getOneBillIncentiveAmt(bill.soldProducts);
      } else {
        unpaidCount++;
        unPaid += getOneBillIncentiveAmt(bill.soldProducts);
      }
    }
    return (
      paid: paid,
      unPaid: unPaid,
      total: paid + unPaid,
      paidCount: paidCount,
      unpaidCount: unpaidCount,
      unapprovedCount: unapprovedCount,
    );
  }

  ({
    double paid,
    double unPaid,
    double totalAmt,
    int paidCount,
    int unPaidCount,
    int approvedCount,
    int rejectedCount,
    int billCount,
    double saleValue,
  })
  getMonthPaymentStats(List<Bill> bills, DateTime date) {
    int currentYear = date.year;
    int currentMonth = date.month;
    double paid = 0;
    double unPaid = 0;
    int paidCount = 0;
    int unPaidCount = 0;
    int approvedCount = 0;
    int rejectedCount = 0;
    int billCount = 0;
    double saleValue = 0;

    for (Bill bill in bills) {
      if (bill.soldDate.year == currentYear &&
          bill.soldDate.month == currentMonth) {
        billCount++;
        saleValue += getSaleValue(bill.soldProducts);
        if (bill.isPaid) {
          paid += getOneBillIncentiveAmt(bill.soldProducts);

          paidCount++;
        } else {
          unPaid += getOneBillIncentiveAmt(bill.soldProducts);
          unPaidCount++;
        }
        if (bill.billStatus == 0) {
          rejectedCount++;
        }
        if (bill.billStatus == 1) {
          approvedCount++;
        }
      }
    }
    return (
      paid: paid,
      unPaid: unPaid,
      totalAmt: paid + unPaid,
      approvedCount: approvedCount,
      billCount: billCount,
      paidCount: paidCount,
      rejectedCount: rejectedCount,
      unPaidCount: unPaidCount,
      saleValue: saleValue,
    );
  }
}
