import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/bill_service.dart';

part 'user_details_event.dart';
part 'user_details_state.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {
  final BillService _billService = BillService();
  final AdminDashboardBloc _adminDashboardBloc;
  UserDetailsBloc(this._adminDashboardBloc)
    : super(UserDetailsState(activeBillSort: null, bills: [])) {
    on<InitializeBillsEvent>((event, emit) {
      emit(UserDetailsState(bills: event.bills));
    });

    on<SortBillEvent>((event, emit) {
      List<Bill> bills = [...state.bills];
      if (state.activeBillSort == BillSort.paid &&
          event.billSort == BillSort.paid) {
        bills = bills.reversed.toList();
      } else if (event.billSort == BillSort.paid) {
        bills.sort((a, b) => a.isPaid ? 1 : -1);
      } else if (state.activeBillSort == BillSort.date &&
          event.billSort == BillSort.date) {
        bills = bills.reversed.toList();
      } else {
        bills.sort((a, b) => a.soldDate.compareTo(b.soldDate));
      }

      emit(state.copyWith(bills: bills, activeBillSort: event.billSort));
    });

    on<MarkPaymentEvent>((event, emit) async {
      List<Bill> bills = [...state.bills];
      try {
        Bill bill = event.bill;
        Bill updatedBill = bills.firstWhere(
          (b) => bill.invoiceId == b.invoiceId,
        );
        updatedBill.isPaid = !updatedBill.isPaid;
        MyUser updatedUser = event.myUser;
        updatedUser.bills = bills;
        emit(state.copyWith(saving: true, selectedBill: state.selectedBill));

        await _billService.markIncentivePayment(
          event.myUser.uid,
          bill.invoiceId,
          bill.isPaid,
        );
        _adminDashboardBloc.add(UpdateUserAndListEvent(event.myUser));

        emit(
          UserDetailsState(
            bills: bills,
            saving: false,
            success: true,
            selectedBill: state.selectedBill,
          ),
        );
      } on FirebaseException catch (e) {
        emit(UserDetailsState(bills: bills, saving: false, error: e.message));
      } catch (e) {
        emit(
          UserDetailsState(
            bills: bills,
            saving: false,
            error: e.toString(),
            selectedBill: state.selectedBill,
          ),
        );
      }
    });

    on<BillStatusChangeEvent>((event, emit) async {
      List<Bill> bills = [...state.bills];

      try {
        Bill bill = event.bill;
        Bill updatedBill = bills.firstWhere(
          (b) => bill.invoiceId == b.invoiceId,
        );
        updatedBill.billStatus = event.billStatus;
        MyUser updatedUser = event.myUser;
        updatedUser.bills = bills;
        emit(
          state.copyWith(billStatusChanging: true, selectedBill: event.bill),
        );

        String? mail = await _billService.changeBillStatus(
          event.myUser.uid,
          bill.invoiceId,
          event.billStatus,
          event.remarks,
        );
        updatedBill.approvedBy = mail;
        _adminDashboardBloc.add(UpdateUserAndListEvent(event.myUser));

        emit(
          UserDetailsState(
            bills: bills,
            billStatusChanging: false,
            selectedBill: event.bill,
            billStatusChangeSuccess: true,
          ),
        );
      } on FirebaseException catch (e) {
        emit(
          UserDetailsState(
            bills: bills,
            billStatusChanging: false,
            selectedBill: state.selectedBill,
            billStatusChangeError: e.message,
          ),
        );
      } catch (e) {
        emit(
          UserDetailsState(
            bills: bills,
            billStatusChanging: false,
            billStatusChangeError: e.toString(),
            selectedBill: state.selectedBill,
          ),
        );
      }
    });
    on<OnSelectedBill>((event, emit) {
      final currentState = state;
      emit(currentState.copyWith(selectedBill: event.bill));
    });
  }
}
