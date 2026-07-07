import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/promoters/presentation/bloc/promoters_bloc.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/assign_to_team.dart';

part 'assign_to_team_state.dart';

class AssignToTeamCubit extends Cubit<AssignToTeamState> {
  final AssignToTeam _assignToTeam;
  final PromotersBloc _promotersBloc;
  AssignToTeamCubit(this._assignToTeam, this._promotersBloc)
    : super(AssignToTeamInitial());
  void toggle(String uid) {
    final updated = state.selectedUids;
    if (updated.contains(uid)) {
      updated.remove(uid);
    } else {
      updated.add(uid);
    }
    emit(AssignToTeamSuccess(selectedUids: updated));
  }

  Future<void> onConfirmTeamAssignment(
    String teamId,
    String managerName,
  ) async {
    final uids = state.selectedUids;
    final uidsList = state.selectedUids.toList();
    emit(AssignToTeamProcessing(selectedUids: uids));
    final results = await _assignToTeam(uidsList, teamId, managerName);
    switch (results) {
      case Success<void>():
        emit(AssignToTeamSuccess(selectedUids: uids));
        _promotersBloc.add(UpdateTeamEvent(teamId, managerName, uidsList));
      case Error<void>(:var failure):
        emit(AssignToTeamError(failure.message));
    }
  }
}
