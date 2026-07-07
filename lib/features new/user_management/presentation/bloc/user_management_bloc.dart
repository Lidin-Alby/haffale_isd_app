import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/bloc/dashboard_admin_bloc.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';
import 'package:isd_application/features%20new/team_management/presentation/bloc/team_bloc.dart';
import 'package:isd_application/features%20new/user_management/domain/usecases/get_all_users.dart';
import 'package:isd_application/features%20new/user_management/domain/usecases/update_user_role.dart';
import 'package:isd_application/shared/entities/my_user.dart';

part 'user_management_event.dart';
part 'user_management_state.dart';

class UserManagementBloc
    extends Bloc<UserManagementEvent, UserManagementState> {
  final GetAllUsers getAllUsers;
  final UpdateUserRole _updateUserRole;
  final TeamBloc _teamBloc;
  final DashboardAdminBloc _adminBloc;
  UserManagementBloc(
    this.getAllUsers,
    this._updateUserRole,
    this._teamBloc,
    this._adminBloc,
  ) : super(UserManagementInitial()) {
    on<FetchAllUsersEvent>(_onFetchAllUsersEvent);
    on<UpdateRoleEvent>(_onUpdateRole);
  }
  Future<void> _onFetchAllUsersEvent(
    FetchAllUsersEvent event,
    Emitter<UserManagementState> emit,
  ) async {
    emit(UserManagementLoading());
    final results = await getAllUsers();
    switch (results) {
      case Success<List<MyUser>>(:var data):
        emit(UserManagementLoaded(data));
      case Error<List<MyUser>>(:var failure):
        emit(UserManagementError(failure.message!));
    }
  }

  Future _onUpdateRole(
    UpdateRoleEvent event,
    Emitter<UserManagementState> emit,
  ) async {
    final uid = event.uid;
    final role = event.updateRole;
    final current = state;

    if (current is! UserManagementLoaded) return;
    emit(UserManagementLoaded(current.myUsers, uid));
    await _updateUserRole(uid, role);
    final update =
        current.myUsers
            .map((e) => e.uid == uid ? e.copyWith(role: role) : e)
            .toList();
    emit(UserManagementLoaded(update, null));

    if (role == Role.manager) {
      _teamBloc.add(
        CreateTeamEvent(
          Team(id: '', managerId: uid, managerName: event.name),
          uid,
        ),
      );
    }
    if (event.oldRole == Role.manager) {
      _teamBloc.add(DeleteTeamEvent(event.teamId));
    }
    _adminBloc.add(FetchDashboardAdminStats());
  }
}
