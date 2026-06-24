import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/get_bills.dart';

part 'bill_event.dart';
part 'bill_state.dart';

class BillBloc extends Bloc<BillEvent, BillState> {
  final GetBills getBills;
  BillBloc({required this.getBills}) : super(BillsInitial()) {
    on<FetchBillsEvent>(_onFetchBillsEvent);
  }
  _onFetchBillsEvent(FetchBillsEvent event, Emitter<BillState> emit) async {
    emit(BillsLoading());
    final results = await getBills(event.uid);
    switch (results) {
      case Success<List<Bill>>(:final data):
        emit(BillsLoaded(bills: data));

      case Error<List<Bill>>(:final failure):
        emit(BillsLoadError(failure.message));
    }
  }
}
