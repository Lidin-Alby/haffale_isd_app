part of 'assign_incentive_cubit.dart';

sealed class AssignIncentiveState {
  final Set<String> selectedUids;
  final String? selectedIncentiveId;

  AssignIncentiveState(this.selectedUids, this.selectedIncentiveId);
}

class AssignIncentiveInitial extends AssignIncentiveState {
  AssignIncentiveInitial(super.selectedUids, super.selectedIncentiveId);
}

class AssignIncentiveProcessing extends AssignIncentiveState {
  AssignIncentiveProcessing(super.selectedUids, super.selectedIncentiveId);
}

class AssignIncentiveSuccess extends AssignIncentiveState {
  AssignIncentiveSuccess(super.selectedUids, super.selectedIncentiveId);
}

class AssignIncentiveError extends AssignIncentiveState {
  final String? error;

  AssignIncentiveError(this.error) : super({}, null);
}
