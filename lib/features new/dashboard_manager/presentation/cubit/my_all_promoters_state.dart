part of 'my_all_promoters_cubit.dart';

sealed class MyAllPromotersState {}

class MyAllPromotersInitial extends MyAllPromotersState {}

class MyAllPromotersLoading extends MyAllPromotersState {}

class MyAllPromotersLoaded extends MyAllPromotersState {
  final List<PromoterSummary> myPromoters;

  MyAllPromotersLoaded(this.myPromoters);
}

class MyAllPromotersError extends MyAllPromotersState {
  final String? error;

  MyAllPromotersError(this.error);
}
