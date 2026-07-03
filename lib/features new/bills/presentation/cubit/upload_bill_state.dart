part of 'upload_bill_cubit.dart';

sealed class UploadBillState {}

class UploadBillInitial extends UploadBillState {}

class UploadingBill extends UploadBillState {
  final double progress;

  UploadingBill(this.progress);
}

class UploadBillSuccess extends UploadBillState {
  final Bill bill;

  UploadBillSuccess(this.bill);
}

class UploadBillError extends UploadBillState {
  final String? error;

  UploadBillError(this.error);
}
