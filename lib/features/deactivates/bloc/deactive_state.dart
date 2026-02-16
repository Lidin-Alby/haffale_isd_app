part of 'deactive_bloc.dart';

class DeactiveState {
  final List<MyUser> deactiveUsers;
  final bool loading;
  final bool loaded;
  final String? loadError;
  final bool changing;
  final bool changed;
  final String? changeError;

  DeactiveState({
    required this.deactiveUsers,
    this.loading = false,
    this.loaded = false,
    this.loadError,
    this.changeError,
    this.changing = false,
    this.changed = false,
  });

  DeactiveState copyWith({
    List<MyUser>? deactiveUsers,
    bool? loading,
    bool? loaded,
    String? loadError,
    bool? changing,
    bool? changed,
    String? changeError,
  }) {
    return DeactiveState(
      deactiveUsers: deactiveUsers ?? this.deactiveUsers,
      loaded: loaded ?? this.loaded,
      loading: loading ?? this.loading,
      loadError: loadError,
      changeError: changeError,
      changing: changing ?? this.changing,
      changed: changed ?? this.changed,
    );
  }
}
