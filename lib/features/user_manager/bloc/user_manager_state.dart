part of 'user_manager_bloc.dart';

class UserManagerState {
  final List<MyUser> everyUsers;
  final bool loading;
  final bool loaded;
  final String? loadError;

  UserManagerState({
    required this.everyUsers,
    this.loading = false,
    this.loaded = false,
    this.loadError,
  });
}
