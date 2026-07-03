part of 'team_bloc.dart';

sealed class TeamEvent {}

class FetchTeamsEvent extends TeamEvent {}

class CreateTeamEvent extends TeamEvent {
  final String uid;
  final Team newTeam;

  CreateTeamEvent(this.newTeam, this.uid);
}

class DeleteTeamEvent extends TeamEvent {
  final String teamId;

  DeleteTeamEvent(this.teamId);
}
