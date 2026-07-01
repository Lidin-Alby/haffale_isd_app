import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/add_bill.dart';

part 'upload_bill_state.dart';

class UploadBillCubit extends Cubit {
  final AddBill addBill;
  UploadBillCubit(this.addBill) : super(UploadBillInitial());

  void uploadBill(
    String uid,
    File file,
    Bill bill,
    Function(double progress) onProgress,
  ) async {
    emit(UploadingBill());
    final results = await addBill(uid, file, bill, onProgress);
    switch (results) {
      case Success<Bill>(:var data):
        emit(UploadBillSuccess(data));
      case Error<Bill>(:var failure):
        emit(UploadBillError(failure.message));
    }
  }
}
