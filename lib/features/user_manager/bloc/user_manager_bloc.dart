import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/user_service.dart';

part 'user_manager_event.dart';
part 'user_manager_state.dart';

class UserManagerBloc extends Bloc<UserManagerEvent, UserManagerState> {
  final _userService = UserService();
  UserManagerBloc() : super(UserManagerState(everyUsers: [])) {
    on<GetEveryUserEvent>((event, emit) async {
      print('hello');
      try {
        emit(UserManagerState(everyUsers: [], loading: true));
        final everyUsers = await _userService.getEveryUsers();
        print(everyUsers);

        emit(
          UserManagerState(
            everyUsers: everyUsers,
            loaded: true,
            loading: false,
          ),
        );
      } catch (e) {
        emit(
          UserManagerState(
            everyUsers: [],
            loading: false,
            loadError: e.toString(),
          ),
        );
      }
    });
  }
}
