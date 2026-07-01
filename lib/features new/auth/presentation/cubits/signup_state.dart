part of 'signup_cubit.dart';

sealed class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final MyUser? myUser;

  SignupSuccess({required this.myUser});
}

class SignupError extends SignupState {
  final String? message;

  SignupError(this.message);
}
