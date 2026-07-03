import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/create_team.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/delete_team.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/get_teams.dart';

part 'team_event.dart';
part 'team_state.dart';

class TeamBloc extends Bloc<TeamEvent, TeamState> {
  final GetTeams _getTeams;
  final CreateTeam _createTeam;
  final DeleteTeam _deleteTeam;
  TeamBloc(this._getTeams, this._createTeam, this._deleteTeam)
    : super(TeamInitial()) {
    on<FetchTeamsEvent>(_onFetchTeamsEvent);
    on<CreateTeamEvent>(_onCreateTeamEvent);
    on<DeleteTeamEvent>(_onDeleteTeamEvent);
  }
  Future<void> _onFetchTeamsEvent(
    FetchTeamsEvent event,
    Emitter<TeamState> emit,
  ) async {
    emit(TeamsLoading());
    final results = await _getTeams();
    switch (results) {
      case Success<List<Team>>(:var data):
        emit(TeamsLoaded(data));
      case Error<List<Team>>(:var failure):
        emit(TeamLoadError(failure.message));
    }
  }

  Future<void> _onCreateTeamEvent(
    CreateTeamEvent event,
    Emitter<TeamState> emit,
  ) async {
    await _createTeam(event.uid, event.newTeam);
  }

  Future<void> _onDeleteTeamEvent(
    DeleteTeamEvent event,
    Emitter<TeamState> emit,
  ) async {
    await _deleteTeam(event.teamId);
  }
}
