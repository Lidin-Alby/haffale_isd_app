part of 'bill_bloc.dart';

sealed class BillEvent {}

class FetchBillsEvent extends BillEvent {
  final String uid;

  FetchBillsEvent({required this.uid});
}

class FetchBillDetailsEvent extends BillEvent {
  final String uid;
  final String invoiceId;

  FetchBillDetailsEvent({required this.uid, required this.invoiceId});
}
