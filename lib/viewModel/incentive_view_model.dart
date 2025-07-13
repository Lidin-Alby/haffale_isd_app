import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:isd_application/models/incentive.dart';

enum IncentiveDataStatus { initial, loading, success, error }

class IncentiveDataState {
  final IncentiveDataStatus status;
  final List<Incentive> incentives;
  final String? error;

  IncentiveDataState({
    required this.status,
    this.incentives = const [],
    this.error,
  });

  factory IncentiveDataState.initial() =>
      IncentiveDataState(status: IncentiveDataStatus.initial);
  factory IncentiveDataState.loading() =>
      IncentiveDataState(status: IncentiveDataStatus.loading);
  factory IncentiveDataState.success(List<Incentive> incentives) =>
      IncentiveDataState(
        status: IncentiveDataStatus.success,
        incentives: incentives,
      );
  factory IncentiveDataState.error(String message) =>
      IncentiveDataState(status: IncentiveDataStatus.error, error: message);
}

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
  final ValueNotifier<IncentiveDataState> incentiveListenable = ValueNotifier(
    IncentiveDataState.initial(),
  );
  final ValueNotifier<IncentiveSaveState<QueryDocumentSnapshot>>
  incentiveSaveListenable = ValueNotifier(IncentiveSaveState.initial());
  Future<QuerySnapshot> getAllIncentives() async {
    var data = await _firestore.collection('incentives').get();
    return data;
  }

  Future addIncentive(Incentive incentive) async {
    incentiveSaveListenable.value = IncentiveSaveState.saving();
    try {
      await _firestore
          .collection('incentives')
          .doc(incentive.incentiveTitle)
          .set(incentive.toJson());

      incentiveSaveListenable.value = IncentiveSaveState.success();
      getAllIncentives();
    } catch (e) {
      incentiveSaveListenable.value = IncentiveSaveState.error(e.toString());
    }
  }

  Future<QuerySnapshot> getSingleIncentive(String incentiveTitle) async {
    var data =
        await _firestore
            .collection('incentives')
            .where('incentiveTitle', isEqualTo: incentiveTitle)
            .get();
    return data;
  }
}
