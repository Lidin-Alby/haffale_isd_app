import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/user_management/domain/usecases/get_all_users.dart';
import 'package:isd_application/shared/entities/my_user.dart';

part 'user_management_event.dart';
part 'user_management_state.dart';

class UserManagementBloc
    extends Bloc<UserManagementEvent, UserManagementState> {
  final GetAllUsers getAllUsers;
  UserManagementBloc(this.getAllUsers) : super(UserManagementInitial()) {
    on<FetchAllUsersEvent>(_onFetchAllUsersEvent);
  }
  Future<void> _onFetchAllUsersEvent(
    FetchAllUsersEvent event,
    Emitter<UserManagementState> emit,
  ) async {
    emit(UserManagementLoading());
    final results = await getAllUsers();
    switch (results) {
      case Success<List<MyUser>>(:var data):
        emit(UserManagementSuccess(data));
      case Error<List<MyUser>>(:var failure):
        emit(UserManagementError(failure.message!));
    }
  }
}
