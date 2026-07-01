import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/usecases/assign_incentive.dart';

part 'assign_incentive_state.dart';

class AssignIncentiveCubit extends Cubit<AssignIncentiveState> {
  final AssignIncentive _assignIncentive;
  AssignIncentiveCubit(this._assignIncentive)
    : super(AssignIncentiveInitial({}, null));
  void onAssignIncentive(String incentiveId) async {
    emit(
      AssignIncentiveProcessing(state.selectedUids, state.selectedIncentiveId),
    );
    final results = await _assignIncentive(
      state.selectedUids.toList(),
      incentiveId,
    );

    switch (results) {
      case Success<String>():
        emit(
          AssignIncentiveSuccess(state.selectedUids, state.selectedIncentiveId),
        );
      case Error<String>(:var failure):
        emit(AssignIncentiveError(failure.message));
    }
  }

  void toggle(String uid) {
    final updated = state.selectedUids;
    if (updated.contains(uid)) {
      updated.remove(uid);
    } else {
      updated.add(uid);
    }
    emit(AssignIncentiveSuccess(updated, state.selectedIncentiveId));
  }

  void clear() {
    emit(AssignIncentiveSuccess({}, state.selectedIncentiveId));
  }
}
