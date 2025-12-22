part of 'user_details_bloc.dart';

class UserDetailsEvent {}

class InitializeBillsEvent extends UserDetailsEvent {
  final List<Bill> bills;

  InitializeBillsEvent(this.bills);
}

class SortBillEvent extends UserDetailsEvent {
  final BillSort billSort;

  SortBillEvent(this.billSort);
}

class MarkPaymentEvent extends UserDetailsEvent {
  final MyUser myUser;
  final Bill bill;

  MarkPaymentEvent({required this.myUser, required this.bill});
}

class OnSelectedBill extends UserDetailsEvent {
  final Bill bill;

  OnSelectedBill(this.bill);
}

class BillStatusChangeEvent extends UserDetailsEvent {
  final MyUser myUser;
  final Bill bill;
  final int billStatus;
  final String remarks;
  BillStatusChangeEvent({
    required this.billStatus,
    required this.bill,
    required this.myUser,
    required this.remarks,
  });
}
