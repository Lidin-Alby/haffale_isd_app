part of 'deactive_bloc.dart';

class DeactiveEvent {}

class FetchDeactiveUsersEvent extends DeactiveEvent {}

class ToggleUserActiveEvent extends DeactiveEvent {
  final bool active;
  final String uid;

  ToggleUserActiveEvent({required this.active, required this.uid});
}
