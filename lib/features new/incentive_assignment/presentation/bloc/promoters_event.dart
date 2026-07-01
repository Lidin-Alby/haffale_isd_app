part of 'promoters_bloc.dart';

sealed class PromotersEvent {}

class FetchPromotersEvent extends PromotersEvent {}

class SortListEvent extends PromotersEvent {
  final MyUser promoter;

  SortListEvent(this.promoter);
}
