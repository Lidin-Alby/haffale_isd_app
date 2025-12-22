import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/dashboard/model/filter.dart';
import 'package:isd_application/models/stats.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/user_service.dart';
part 'admin_dashboard_event.dart';
part 'admin_dashborad_state.dart';

class AdminDashboardBloc
    extends Bloc<AdminDashboardEvent, AdminDashboradState> {
  final _userService = UserService();
  final defaultFilter = {UserFilter.employee, UserFilter.promotor};
  List<MyUser> _allUsers = [];
  AdminDashboardBloc() : super(AdminDashboardInitial()) {
    on<FetchAllUsersEvent>((event, emit) async {
      try {
        emit(AdminDashboardLoading());
        final myUsers = await _userService.getAllUsers();

        _allUsers = myUsers;
        emit(AdminDashboardLoaded(myUsers, defaultFilter));
      } catch (e) {
        emit(AdminDashboardError(e.toString()));
      }
    });

    on<OnFilterChangeEvent>((event, emit) {
      final currentFilters = {...state.activeFilters};
      final newFilter = event.filter;
      if (state is AdminDashboardLoaded) {
        final Set<UserFilter> updatedFilter;
        if (currentFilters.length > 1 && currentFilters.contains(newFilter)) {
          updatedFilter = currentFilters..remove(newFilter);
        } else {
          updatedFilter = currentFilters..add(newFilter);
        }
        final updatedUsers =
            _allUsers
                .where(
                  (user) => _userService.getFilteredUsers(user, updatedFilter),
                )
                .toList();
        emit(AdminDashboardLoaded(updatedUsers, updatedFilter));
      }
    });

    on<UpdateUserAndListEvent>((event, emit) {
      final users = [...(state as AdminDashboardLoaded).myUsers];
      final updatedUser = event.updatedUser;

      final index = users.indexWhere((user) => user.uid == updatedUser.uid);
      users[index] = updatedUser;
      final bills = updatedUser.bills!;
      updatedUser.stats = Stats.fromBills(bills, DateTime.now());

      emit(
        AdminDashboardLoaded(
          users,
          state.activeFilters,
          selectedUser: state.selectedUser,
        ),
      );
    });

    on<OnscrollEndEvent>((event, emit) {
      // if (state is AdminDashboardLoaded) {
      emit((state as AdminDashboardLoaded).copyWith(inEnd: event.isEnd));
      // } else if (state is AdminDashboardInitial) {
      //   emit(AdminDashboardInitial());
      // }
    });

    on<CanScollEvent>((event, emit) {
      emit(
        (state as AdminDashboardLoaded).copyWith(canScroll: event.canScroll),
      );
    });

    on<OnDateSelectEvent>((event, emit) {
      if (state is AdminDashboardLoaded) {
        if (event.start) {
          emit(
            (state as AdminDashboardLoaded).copyWith(startDate: event.dateTime),
          );
        } else {
          emit(
            (state as AdminDashboardLoaded).copyWith(endDate: event.dateTime),
          );
        }
      }
    });

    on<DownloadCSVEvent>((event, emit) async {
      emit((state as AdminDashboardLoaded).copyWith(downloading: true));
      try {
        await _userService.downloadCSV(event.startDate, event.endDate);
        emit(
          (state as AdminDashboardLoaded).copyWith(
            downloadSuccess: true,
            downloading: false,
          ),
        );
      } on FirebaseException catch (e) {
        emit(
          (state as AdminDashboardLoaded).copyWith(
            downloadError: e.message,
            downloading: false,
          ),
        );
      } catch (e) {
        emit(
          (state as AdminDashboardLoaded).copyWith(
            downloadError: e.toString(),
            downloading: false,
          ),
        );
      }
    });
    on<OnSelectedUser>((event, emit) {
      final currentState = state as AdminDashboardLoaded;
      emit(currentState.copyWith(selectedUser: event.myUser));
    });
  }
}
