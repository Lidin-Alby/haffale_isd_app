import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/usecases/assign_incentive.dart';
import 'package:isd_application/features%20new/promoters/presentation/bloc/promoters_bloc.dart';

part 'assign_incentive_state.dart';

class AssignIncentiveCubit extends Cubit<AssignIncentiveState> {
  final AssignIncentive _assignIncentive;
  final PromotersBloc _promotersBloc;
  AssignIncentiveCubit(this._assignIncentive, this._promotersBloc)
    : super(AssignIncentiveInitial({}, null));
  void onAssignIncentive(String incentiveId, String incentiveName) async {
    emit(
      AssignIncentiveProcessing(state.selectedUids, state.selectedIncentiveId),
    );
    final uidsList = state.selectedUids.toList();
    final results = await _assignIncentive(
      uidsList,
      incentiveId,
      incentiveName,
    );

    switch (results) {
      case Success<String>():
        emit(
          AssignIncentiveSuccess(state.selectedUids, state.selectedIncentiveId),
        );
        _promotersBloc.add(
          UpdateIncentiveEvent(incentiveId, incentiveName, uidsList),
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
