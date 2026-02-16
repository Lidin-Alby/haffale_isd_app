part of 'all_bill_bloc.dart';

class AllBillEvent {}

class FetchAllBillsEvent extends AllBillEvent {}

class DeleteBillEvent extends AllBillEvent {
  final Bill bill;

  DeleteBillEvent(this.bill);
}

class UpdateNewBill extends AllBillEvent {
  final Bill bill;

  UpdateNewBill(this.bill);
}
