part of 'auth_bloc.dart';

class AuthState {
  final bool isLoginPage;
  final bool isLoading;
  final String? userRole;
  final String? error;
  final bool isEmployee;
  final String? changePasswordError;
  final bool changePasswordLoading;
  final bool changePasswordSuccess;

  AuthState({
    this.isLoginPage = true,
    this.isLoading = false,
    this.error,
    this.userRole,
    this.isEmployee = false,
    this.changePasswordError,

    this.changePasswordLoading = false,
    this.changePasswordSuccess = false,
  });
  AuthState copyWith({
    bool? isLoginPage,
    bool? isLoading,
    String? error,
    bool? isEmployee,
    String? changePasswordError,
    bool? changePasswordLoading,
    bool? changePasswordSuccess,
  }) {
    return AuthState(
      userRole: userRole,
      isLoginPage: isLoginPage ?? this.isLoginPage,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isEmployee: isEmployee ?? this.isEmployee,
    );
  }
}
