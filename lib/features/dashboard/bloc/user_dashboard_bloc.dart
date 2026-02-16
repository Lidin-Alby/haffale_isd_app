import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/stats.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/auth_service.dart';
import 'package:isd_application/service/user_service.dart';

part 'user_dashboard_state.dart';
part 'user_dashboard_event.dart';

class UserDashboardBloc extends Bloc<UserDashboardEvent, UserDashboardState> {
  final _userService = UserService();
  final _authService = AuthService();
  UserDashboardBloc() : super(UserDashBoardInitial()) {
    on<FetchUserDetailsEvent>((event, emit) async {
      DateTime now = DateTime.now();
      try {
        String? uid = _authService.getCurrentUserUid();
        MyUser myUser = await _userService.getSingleUser(
          uid!,
          startDate: DateTime(now.year, now.month, 1),
          endDate: DateTime(now.year, now.month + 1, 0),
        );

        emit(UserDetailsLoaded(myUser));
      } on FirebaseException catch (e) {
        emit(UserDetailsError(e.message.toString()));
      } catch (e) {
        emit(UserDetailsError(e.toString()));
      }
    });
    on<AddNewBillEvent>((event, emit) {
      MyUser myUser = (state as UserDetailsLoaded).myUser;
      List<Bill> updatedBills = [...myUser.bills ?? []];
      Bill newBill = event.bill;
      DateTime now = DateTime.now();
      if (newBill.soldDate.month == now.month &&
          newBill.soldDate.year == now.year) {
        updatedBills.add(newBill);
      }
      myUser.bills = updatedBills;
      myUser.allBills = [...myUser.allBills ?? [], newBill];

      myUser.stats = Stats.fromBills(myUser.allBills ?? [], DateTime.now());
      emit(UserDetailsLoaded(myUser));
    });
    on<UpdateDeleteBillEvent>((event, emit) {
      MyUser myUser = (state as UserDetailsLoaded).myUser;

      List<Bill> bills = [...myUser.bills ?? []];
      bills.removeWhere((bill) => bill.invoiceId == event.bill.invoiceId);
      myUser.allBills!.removeWhere(
        (bill) => bill.invoiceId == event.bill.invoiceId,
      );

      myUser.bills = bills;
      myUser.stats = Stats.fromBills(myUser.allBills ?? [], DateTime.now());
      emit(UserDetailsLoaded(myUser));
    });
  }
}
