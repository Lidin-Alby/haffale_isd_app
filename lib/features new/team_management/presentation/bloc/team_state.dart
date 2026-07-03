part of 'team_bloc.dart';

sealed class TeamState {}

class TeamInitial extends TeamState {}

class TeamsLoading extends TeamState {}

class TeamsLoaded extends TeamState {
  final List<Team> teams;

  TeamsLoaded(this.teams);
}

class TeamLoadError extends TeamState {
  final String? error;

  TeamLoadError(this.error);
}
