part of 'auth_bloc.dart';

sealed class AuthEvent {}

class AuthStatusRequested extends AuthEvent {
  User? user;
}

class _AuthUserChange extends AuthEvent {
  final User? user;

  _AuthUserChange(this.user);
}

class OnAuthToggleChange extends AuthEvent {
  final bool isLoginPage;

  OnAuthToggleChange(this.isLoginPage);
}

class EmployeeToggleEvent extends AuthEvent {
  final bool isEmployee;

  EmployeeToggleEvent({this.isEmployee = false});
}

class OnLoginPressed extends AuthEvent {
  final String email;
  final String password;

  OnLoginPressed({required this.email, required this.password});
}

class OnSignupPressed extends AuthEvent {
  final MyUser myUser;
  final String password;

  OnSignupPressed(this.myUser, this.password);
}

class OnChangePasswordPressed extends AuthEvent {
  final String email;

  OnChangePasswordPressed(this.email);
}

class OnLogoutPressed extends AuthEvent {}
