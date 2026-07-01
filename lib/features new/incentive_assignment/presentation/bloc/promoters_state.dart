part of 'promoters_bloc.dart';

sealed class PromotersState {}

class PromotersInitial extends PromotersState {}

class PromotersLoading extends PromotersState {}

class PromotersLoaded extends PromotersState {
  final List<MyUser> promoters;

  PromotersLoaded(this.promoters);
}

class PromotersLoadError extends PromotersState {
  final String? error;

  PromotersLoadError(this.error);
}
