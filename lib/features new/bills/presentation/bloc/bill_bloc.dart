import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/get_bills.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/update_bill_status.dart';

part 'bill_event.dart';
part 'bill_state.dart';

class BillBloc extends Bloc<BillEvent, BillState> {
  final GetBills _getBills;
  final UpdateBillStatus _updateBillStatus;
  BillBloc(this._getBills, this._updateBillStatus) : super(BillsInitial()) {
    on<FetchBillsEvent>(_onFetchBillsEvent);
    on<UpdateBillStatusEvent>(_onUpdateBillStatus);
  }
  _onFetchBillsEvent(FetchBillsEvent event, Emitter<BillState> emit) async {
    emit(BillsLoading());
    final results = await _getBills(event.uid);
    switch (results) {
      case Success<List<Bill>>(:final data):
        emit(BillsLoaded(bills: data));

      case Error<List<Bill>>(:final failure):
        emit(BillsLoadError(failure.message));
    }
  }

  _onUpdateBillStatus(
    UpdateBillStatusEvent event,
    Emitter<BillState> emit,
  ) async {
    await _updateBillStatus(
      event.uid,
      event.invoiceId,
      event.newStatus,
      event.remarks,
    );
    final current = state;
    if (current is! BillsLoaded) return;
    final updated =
        current.bills.map((e) {
          if (e.invoiceId == event.invoiceId) {
            return e.copyWith(billStatus: event.newStatus);
          }
          return e;
        }).toList();
    emit(BillsLoaded(bills: updated));
  }
}
