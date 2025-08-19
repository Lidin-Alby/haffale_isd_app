import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/category_and_products.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';

//save

enum IncentiveSaveStatus { initial, saving, success, error }

class IncentiveSaveState<T> {
  final IncentiveSaveStatus status;
  final String? error;

  IncentiveSaveState({required this.status, this.error});

  factory IncentiveSaveState.initial() =>
      IncentiveSaveState(status: IncentiveSaveStatus.initial);
  factory IncentiveSaveState.saving() =>
      IncentiveSaveState(status: IncentiveSaveStatus.saving);
  factory IncentiveSaveState.success() =>
      IncentiveSaveState(status: IncentiveSaveStatus.success);
  factory IncentiveSaveState.error(String message) =>
      IncentiveSaveState(status: IncentiveSaveStatus.error, error: message);
}

class IncentiveViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final ValueNotifier<IncentiveSaveState<QueryDocumentSnapshot>>
  incentiveSaveListenable = ValueNotifier(IncentiveSaveState.initial());
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();

  Future<List<Incentive>> getAllIncentives() async {
    try {
      var data = await _firestore.collection('incentives').get();
      return data.docs.map((e) => Incentive.fromJson(e.data())).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future addIncentive(Incentive incentive, String? oldIncentiveTitle) async {
    incentiveSaveListenable.value = IncentiveSaveState.saving();

    try {
      await _firestore
          .collection('incentives')
          .doc(incentive.incentiveTitle)
          .set(incentive.toJson());
      if (oldIncentiveTitle != null) {
        try {
          List<CategoryAndProducts> categoryAndProducts =
              await _categoryAndProductViewModel.getCategoriesAndProducts(
                oldIncentiveTitle,
              );
          _categoryAndProductViewModel.saveCategory(
            incentive.incentiveTitle,
            categoryAndProducts,
            false,
          );
        } catch (e) {
          incentiveSaveListenable.value = IncentiveSaveState.error(
            e.toString(),
          );
        }
      }
      incentiveSaveListenable.value = IncentiveSaveState.success();
    } catch (e) {
      incentiveSaveListenable.value = IncentiveSaveState.error(e.toString());
    }
  }

  Future deleteIncentive(String incentiveTitle) async {
    try {
      await _firestore.collection('incentives').doc(incentiveTitle).delete();
    } catch (e) {
      rethrow;
    }
  }
}
