part of 'add_incentive_cubit.dart';

sealed class AddIncentiveState {}

class AddIncentiveInitial extends AddIncentiveState {}

class AddIncentiveProcessing extends AddIncentiveState {}

class AddIncentiveSucess extends AddIncentiveState {
  final Incentive incentive;

  AddIncentiveSucess(this.incentive);
}

class AddIncentiveError extends AddIncentiveState {
  final String? error;

  AddIncentiveError(this.error);
}
