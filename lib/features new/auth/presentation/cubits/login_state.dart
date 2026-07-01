part of 'login_cubit.dart';

sealed class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final MyUser? myUser;

  LoginSuccess({required this.myUser});
}

class LoginError extends LoginState {
  final String? message;

  LoginError(this.message);
}
