part of 'user_management_bloc.dart';

sealed class UserManagementState {}

class UserManagementInitial extends UserManagementState {}

class UserManagementLoading extends UserManagementState {}

class UserManagementLoaded extends UserManagementState {
  final List<MyUser> myUsers;
  final String? uid;

  UserManagementLoaded(this.myUsers, [this.uid]);
}

class UserManagementError extends UserManagementState {
  final String error;

  UserManagementError(this.error);
}
