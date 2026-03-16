import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/auth_service.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService = AuthService();
  AuthBloc() : super(AuthState()) {
    on<OnAuthToggleChange>((event, emit) {
      if (state.isLoginPage != event.isLoginPage) {
        emit(AuthState(isLoginPage: !state.isLoginPage));
      }
    });
    on<OnLoginPressed>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        await _authService.login(event.email, event.password);
      } on FirebaseAuthException catch (e) {
        emit(state.copyWith(error: e.message, isLoading: false));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), isLoading: false));
      }
    });

    on<EmployeeToggleEvent>((event, emit) {
      emit(state.copyWith(isEmployee: !state.isEmployee));
    });

    on<OnChangePasswordPressed>((event, emit) async {
      emit(AuthState(changePasswordLoading: true));
      try {
        await _authService.forgotPassword(event.email);
        emit(
          AuthState(changePasswordLoading: false, changePasswordSuccess: true),
        );
      } on FirebaseException catch (e) {
        emit(
          AuthState(
            changePasswordLoading: false,
            changePasswordError: e.message,
          ),
        );
      } catch (e) {
        emit(
          AuthState(
            changePasswordLoading: false,
            changePasswordError: e.toString(),
          ),
        );
      }
    });

    on<OnLogoutPressed>((event, emit) async {
      await _authService.logout();
    });
  }
}
