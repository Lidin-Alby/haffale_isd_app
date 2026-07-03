part of 'delete_bill_cubit.dart';

sealed class DeleteBillState {}

class DeleteBillInitial extends DeleteBillState {}

class DeleteBillProcessing extends DeleteBillState {}

class DeleteBillSuccess extends DeleteBillState {}

class DeleteBillError extends DeleteBillState {
  final String? error;

  DeleteBillError(this.error);
}
