import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/user_dashboard_bloc.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/service/auth_service.dart';
import 'package:isd_application/service/bill_service.dart';

part 'all_bill_event.dart';
part 'all_bill_state.dart';

class AllBillBloc extends Bloc<AllBillEvent, AllBillState> {
  final UserDashboardBloc _userDashboardBloc;
  final _billService = BillService();
  final _authService = AuthService();
  AllBillBloc(this._userDashboardBloc) : super(AllBillState(loading: true)) {
    String? uid = _authService.getCurrentUserUid();

    on<FetchAllBillsEvent>((event, emit) async {
      uid ??= _authService.getCurrentUserUid();
      try {
        List<Bill> bills = await _billService.fetchBills(uid!);
        emit(AllBillState(loaded: true, allBills: bills));
      } on FirebaseException catch (e) {
        emit(AllBillState(error: e.message));
      } catch (e) {
        emit(AllBillState(error: e.toString()));
      }
    });
    on<DeleteBillEvent>((event, emit) async {
      emit(state.copyWith(deleting: true, deleted: false));

      Bill bill = event.bill;
      try {
        await _billService.deleteBillEntry(uid!, bill);
        List<Bill> updatedList = [...state.allBills];
        updatedList.removeWhere((b) => b.invoiceId == bill.invoiceId);
        emit(
          state.copyWith(allBills: updatedList, deleted: true, deleting: false),
        );
        _userDashboardBloc.add(UpdateDeleteBillEvent(bill));
      } on FirebaseException catch (e) {
        state.copyWith(error: e.message, deleting: false);
      } catch (e) {
        state.copyWith(error: e.toString(), deleting: false);
      }
    });
    on<UpdateNewBill>((event, emit) {
      emit(
        state.copyWith(
          allBills: [...state.allBills, event.bill],
          deleted: true,
          deleting: false,
        ),
      );
    });
  }
}
