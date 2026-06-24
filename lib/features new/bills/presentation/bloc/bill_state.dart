part of 'bill_bloc.dart';

sealed class BillState {}

class BillsInitial extends BillState {}

class BillsLoading extends BillState {}

class BillsLoaded extends BillState {
  final List<Bill> bills;

  BillsLoaded({required this.bills});
}

class BillsLoadError extends BillState {
  final String? error;

  BillsLoadError(this.error);
}
