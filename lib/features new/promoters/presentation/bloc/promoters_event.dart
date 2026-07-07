part of 'promoters_bloc.dart';

sealed class PromotersEvent {}

class FetchPromotersEvent extends PromotersEvent {}

class UpdateTeamEvent extends PromotersEvent {
  final List<String> uids;
  final String teamId;
  final String managerName;

  UpdateTeamEvent(this.teamId, this.managerName, this.uids);
}

class UpdateIncentiveEvent extends PromotersEvent {
  final List<String> uids;

  final String incentiveId;
  final String incentiveName;

  UpdateIncentiveEvent(this.incentiveId, this.incentiveName, this.uids);
}
