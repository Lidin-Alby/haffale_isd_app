part of 'auth_bloc.dart';

sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthSuccess extends AuthState {
  final MyUser myUser;

  AuthSuccess(this.myUser);
}

class Unauthenticated extends AuthState {}

class AuthError extends AuthState {}
