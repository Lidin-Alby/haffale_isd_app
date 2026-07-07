import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/add_bill.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/bloc/promoter_dashboard_bloc.dart';

part 'upload_bill_state.dart';

class UploadBillCubit extends Cubit<UploadBillState> {
  final AddBill addBill;
  final PromoterDashboardBloc _promoterDashboardBloc;
  UploadBillCubit(this.addBill, this._promoterDashboardBloc)
    : super(UploadBillInitial());

  void uploadBill(
    String uid,
    Uint8List fileBytes,
    Bill bill,
    String filename,
  ) async {
    emit(UploadingBill(0));
    final results = await addBill(uid, fileBytes, filename, bill, (progress) {
      emit(UploadingBill(progress));
    });
    switch (results) {
      case Success<Bill>(:var data):
        emit(UploadBillSuccess(data));
        if (bill.soldDate.month == DateTime.now().month) {
          _promoterDashboardBloc.add(
            FetchPromoterDashboard(uid: uid, month: bill.soldDate.month),
          );
        }
      case Error<Bill>(:var failure):
        emit(UploadBillError(failure.message));
    }
  }
}
