part of 'user_management_bloc.dart';

abstract class UserManagementEvent {}

class FetchAllUsersEvent extends UserManagementEvent {}

class UpdateRoleEvent extends UserManagementEvent {
  final String uid;
  final Role updateRole;
  final String name;
  final Role oldRole;
  final String teamId;

  UpdateRoleEvent({
    required this.uid,
    required this.updateRole,
    required this.name,
    required this.oldRole,
    required this.teamId,
  });
}
