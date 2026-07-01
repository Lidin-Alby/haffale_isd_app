part of 'incentive_bloc.dart';

sealed class IncentiveEvent {}

class FetchIncentivesEvent extends IncentiveEvent {}

class AppendIncentive extends IncentiveEvent {
  final Incentive incentive;

  AppendIncentive(this.incentive);
}

class UpdateCategoryCount extends IncentiveEvent {
  final String incentiveId;

  UpdateCategoryCount(this.incentiveId);
}
