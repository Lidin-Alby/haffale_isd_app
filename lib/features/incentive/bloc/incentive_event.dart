part of 'incentive_bloc.dart';

abstract class IncentiveEvent {}

class FetchIncentivesEvent extends IncentiveEvent {}

class SelectIncentiveEvent extends IncentiveEvent {
  final String? incentiveTitle;

  SelectIncentiveEvent(this.incentiveTitle);
}

class NewIncentiveEvent extends IncentiveEvent {
  final Incentive incentive;
  final String? oldIncentiveTitle;

  NewIncentiveEvent(this.incentive, this.oldIncentiveTitle);
}

class OnDeleteIncentiveEvent extends IncentiveEvent {
  final String incentiveTitle;

  OnDeleteIncentiveEvent(this.incentiveTitle);
}

class AssignIncentiveEvent extends IncentiveEvent {
  final List<Incentive> incentives;
  final MyUser myUser;
  final String incentiveName;

  AssignIncentiveEvent(this.incentives, this.myUser, this.incentiveName);
}
