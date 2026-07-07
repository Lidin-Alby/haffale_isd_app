part of 'password_reset_cubit.dart';

sealed class PasswordResetState {}

class PasswordResetInitital extends PasswordResetState {}

class PasswordResetProcessing extends PasswordResetState {}

class PasswordResetSuccess extends PasswordResetState {}

class PasswordResetError extends PasswordResetState {
  final String? error;

  PasswordResetError(this.error);
}
