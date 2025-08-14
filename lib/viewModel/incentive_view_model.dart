import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:isd_application/models/incentive.dart';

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
  // final ValueNotifier<IncentiveDataState> incentiveListenable = ValueNotifier(
  //   IncentiveDataState.initial(),
  // );
  final ValueNotifier<IncentiveSaveState<QueryDocumentSnapshot>>
  incentiveSaveListenable = ValueNotifier(IncentiveSaveState.initial());

  Future<List<Incentive>> getAllIncentives() async {
    try {
      var data = await _firestore.collection('incentives').get();
      return data.docs.map((e) => Incentive.fromJson(e.data())).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future addIncentive(Incentive incentive) async {
    incentiveSaveListenable.value = IncentiveSaveState.saving();

    try {
      await _firestore
          .collection('incentives')
          .doc(incentive.incentiveTitle)
          .set(incentive.toJson());
      incentiveSaveListenable.value = IncentiveSaveState.success();
    } catch (e) {
      incentiveSaveListenable.value = IncentiveSaveState.error(e.toString());
    }
  }
}
