import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/delete_bill.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/bloc/promoter_dashboard_bloc.dart';

part 'delete_bill_state.dart';

class DeleteBillCubit extends Cubit<DeleteBillState> {
  final DeleteBill _deleteBill;
  final PromoterDashboardBloc _promoterDashboardBloc;
  DeleteBillCubit(this._deleteBill, this._promoterDashboardBloc)
    : super(DeleteBillInitial());
  Future<void> onDelete(
    String uid,
    String invoiceId,
    DateTime soldDate,
    String invoiceUrl,
  ) async {
    emit(DeleteBillProcessing());
    final results = await _deleteBill(uid, invoiceId, invoiceUrl);
    switch (results) {
      case Success<void>():
        emit(DeleteBillSuccess());
        if (soldDate.month == DateTime.now().month) {
          _promoterDashboardBloc.add(
            FetchPromoterDashboard(uid: uid, month: soldDate.month),
          );
        }
      case Error<void>(:var failure):
        emit(DeleteBillError(failure.message));
    }
  }
}
