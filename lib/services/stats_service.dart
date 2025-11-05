import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';

class StatsService {
  int getOneTotalQty(List<SoldProduct> soldProducts) {
    int sum = soldProducts.fold(
      0,
      (total, soldProduct) => total + soldProduct.qty,
    );
    return sum;
  }

  double getOneBillIncentiveAmt(List<SoldProduct> soldProducts) {
    double sum = soldProducts.fold(
      0,
      (total, soldProduct) =>
          total + (soldProduct.incentiveAmt * soldProduct.qty),
    );
    return sum;
  }

  int getTotalQty(List<Bill> bills) {
    int totalQty = 0;
    for (Bill bill in bills) {
      totalQty += getOneTotalQty(bill.soldProducts);
    }
    return totalQty;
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

  double getTotalIncentive(List<Bill> bills) {
    double totalIncentive = 0;
    for (Bill bill in bills) {
      totalIncentive += getOneBillIncentiveAmt(bill.soldProducts);
    }
    return totalIncentive;
  }

  // ({double paid, double unPaid, double total, int totalQty}) getPaymentStats(
  //   List<Bill> bills,
  // ) {
  //   double paid = 0;
  //   double unPaid = 0;
  //   int totalQty = 0;

  //   for (Bill bill in bills) {
  //     totalQty += getOneTotalQty(bill.soldProducts);
  //     if (bill.isPaid) {
  //       paid += getOneBillIncentiveAmt(bill.soldProducts);
  //     } else {
  //       unPaid += getOneBillIncentiveAmt(bill.soldProducts);
  //     }
  //   }
  //   return (
  //     paid: paid,
  //     unPaid: unPaid,
  //     total: paid + unPaid,
  //     totalQty: totalQty,
  //   );
  // }
}
