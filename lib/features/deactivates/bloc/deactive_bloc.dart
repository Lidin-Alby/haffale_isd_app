import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/user_service.dart';

part 'deactive_event.dart';
part 'deactive_state.dart';

class DeactiveBloc extends Bloc<DeactiveEvent, DeactiveState> {
  final _userService = UserService();
  DeactiveBloc() : super(DeactiveState(deactiveUsers: [])) {
    on<FetchDeactiveUsersEvent>((event, emit) async {
      emit(state.copyWith(loading: true));
      try {
        List<MyUser> deactiveUsers =
            await _userService.getActiveDeactiveUsers();
        emit(
          DeactiveState(
            deactiveUsers: deactiveUsers,
            loaded: true,
            loading: false,
          ),
        );
      } on FirebaseException catch (e) {
        emit(state.copyWith(loading: false, loadError: e.message));
      } catch (e) {
        emit(state.copyWith(loading: false, loadError: e.toString()));
      }
    });

    on<ToggleUserActiveEvent>((event, emit) async {
      emit(state.copyWith(changing: true));
      try {
        final updatedList = [...state.deactiveUsers];
        await _userService.toggleActiveUser(event.uid, event.active);
        MyUser user = updatedList.firstWhere((user) => user.uid == event.uid);
        if (event.active) {
          user.role = 'out';
        } else {
          user.role = 'user';
        }
        emit(state.copyWith(deactiveUsers: updatedList, changed: true));
      } on FirebaseException catch (e) {
        emit(state.copyWith(changing: false, changeError: e.message));
      } catch (e) {
        emit(state.copyWith(changing: false, changeError: e.toString()));
      }
    });
  }
}
