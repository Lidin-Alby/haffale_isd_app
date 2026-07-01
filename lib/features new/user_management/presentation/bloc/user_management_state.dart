part of 'user_management_bloc.dart';

sealed class UserManagementState {}

class UserManagementInitial extends UserManagementState {}

class UserManagementLoading extends UserManagementState {}

class UserManagementSuccess extends UserManagementState {
  final List<MyUser> myUsers;

  UserManagementSuccess(this.myUsers);
}

class UserManagementError extends UserManagementState {
  final String error;

  UserManagementError(this.error);
}
