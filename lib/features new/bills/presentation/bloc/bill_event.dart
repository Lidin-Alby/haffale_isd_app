part of 'bill_bloc.dart';

sealed class BillEvent {}

class FetchBillsEvent extends BillEvent {
  final String uid;

  FetchBillsEvent({required this.uid});
}

class UpdateBillStatusEvent extends BillEvent {
  final String uid;
  final String invoiceId;
  final BillStatus newStatus;
  final String? remarks;

  UpdateBillStatusEvent({
    required this.invoiceId,
    required this.newStatus,
    required this.uid,
    this.remarks,
  });
}

// class FetchBillDetailsEvent extends BillEvent {
//   final String uid;
//   final String invoiceId;

//   FetchBillDetailsEvent({required this.uid, required this.invoiceId});
// }
