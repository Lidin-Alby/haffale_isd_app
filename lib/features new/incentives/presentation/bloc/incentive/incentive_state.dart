part of 'incentive_bloc.dart';

sealed class IncentiveState {}

class IncentiveInitial extends IncentiveState {}

class IncentiveLoading extends IncentiveState {}

class IncentiveLoaded extends IncentiveState {
  final List<Incentive> incentives;

  IncentiveLoaded(this.incentives);
}

class IncentiveError extends IncentiveState {
  final String? error;

  IncentiveError({required this.error});
}
