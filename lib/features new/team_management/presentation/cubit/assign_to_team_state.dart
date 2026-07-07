part of 'assign_to_team_cubit.dart';

sealed class AssignToTeamState {
  final Set<String> selectedUids;
  // final String teamId;
  // final String managerName;

  AssignToTeamState({
    required this.selectedUids,
    // required this.teamId,
    // required this.managerName,
  });
}

class AssignToTeamInitial extends AssignToTeamState {
  AssignToTeamInitial() : super(selectedUids: {});
}

class AssignToTeamProcessing extends AssignToTeamState {
  AssignToTeamProcessing({required super.selectedUids});
}

class AssignToTeamSuccess extends AssignToTeamState {
  AssignToTeamSuccess({required super.selectedUids});
}

class AssignToTeamError extends AssignToTeamState {
  final String? error;

  AssignToTeamError(this.error) : super(selectedUids: {});
}
