import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/category_and_products.dart';
import 'package:isd_application/models/sold_product.dart';

enum CategoryAndProductSaveStatus { initial, saving, success, error }

class CategoryAndProductSaveState<T> {
  final CategoryAndProductSaveStatus status;
  final String? error;

  CategoryAndProductSaveState({required this.status, this.error});

  factory CategoryAndProductSaveState.initial() =>
      CategoryAndProductSaveState(status: CategoryAndProductSaveStatus.initial);
  factory CategoryAndProductSaveState.saving() =>
      CategoryAndProductSaveState(status: CategoryAndProductSaveStatus.saving);
  factory CategoryAndProductSaveState.success() =>
      CategoryAndProductSaveState(status: CategoryAndProductSaveStatus.success);
  factory CategoryAndProductSaveState.error(String message) =>
      CategoryAndProductSaveState(
        status: CategoryAndProductSaveStatus.error,
        error: message,
      );
}

class CategoryAndProductViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ValueNotifier<CategoryAndProductSaveState>
  categoryAndProductSaveListenable = ValueNotifier(
    CategoryAndProductSaveState.initial(),
  );

  Future<List<CategoryAndProducts>> getCategoriesAndProducts(
    String incentiveTitle,
  ) async {
    var data =
        await _firestore
            .collection('incentives')
            .doc(incentiveTitle)
            .collection('categories')
            .get();

    final lis =
        data.docs.map((e) => CategoryAndProducts.fromJson(e.data())).toList();
    return lis;
  }

  Future saveCategory(
    String incentiveTitle,
    List<CategoryAndProducts> categoryAndProducts,
    bool update,
  ) async {
    categoryAndProductSaveListenable.value =
        CategoryAndProductSaveState.saving();
    try {
      for (CategoryAndProducts categoryAndProduct in categoryAndProducts) {
        await _firestore
            .collection('incentives')
            .doc(incentiveTitle)
            .collection('categories')
            .doc(categoryAndProduct.category)
            .set(categoryAndProduct.toJson(), SetOptions(merge: !update));
      }
      categoryAndProductSaveListenable.value =
          CategoryAndProductSaveState.success();
    } catch (e) {
      CategoryAndProductSaveState.error(e.toString());
    }
  }

  int getTotalQty(List<SoldProduct> soldProducts) {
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

  MapEntry getTopSeller(List<Bill> bills) {
    if (bills.isEmpty) {
      return MapEntry('No Sales', 0);
    }
    Map sales = {};
    for (Bill bill in bills) {
      for (SoldProduct soldProduct in bill.soldProducts) {
        String productName = soldProduct.productName;
        if (sales.containsKey(productName)) {
          sales[productName] += soldProduct.qty;
        } else {
          sales[productName] = soldProduct.qty;
        }
      }
    }
    MapEntry topSeller = sales.entries.reduce(
      (current, next) => current.value > next.value ? current : next,
    );
    return topSeller;
  }

  ({
    double paid,
    double unPaid,
    double total,
    int totalQty,
    int unpaidCount,
    int paidCount,
    int unapprovedCount,
  })
  
  getPaymentStats(List<Bill> bills) {
    double paid = 0;
    double unPaid = 0;
    int totalQty = 0;
    int unpaidCount = 0;
    int paidCount = 0;
    int unapprovedCount = 0;

    for (Bill bill in bills) {
      totalQty += getTotalQty(bill.soldProducts);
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
      totalQty: totalQty,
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

  deleteCategory(String incentiveTitle, String category) async {
    try {
      await _firestore
          .collection('incentives')
          .doc(incentiveTitle)
          .collection('categories')
          .doc(category)
          .delete();
    } catch (e) {
      rethrow;
    }
  }

  double getSaleValue(List<SoldProduct> soldProducts) {
    double total = 0;
    for (SoldProduct product in soldProducts) {
      total += product.value;
    }

    return total;
  }
}
