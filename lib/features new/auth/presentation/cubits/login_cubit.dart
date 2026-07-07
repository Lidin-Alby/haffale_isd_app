import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/login.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final Login login;
  LoginCubit(this.login) : super(LoginInitial());
  Future<void> onLoginSubmit(String email, String password) async {
    emit(LoginLoading());
    final results = await login(email, password);
    switch (results) {
      case Success<MyUser>(:final data):
        emit(LoginSuccess(myUser: data));
      case Error<MyUser>(:final failure):
        if (failure is ValidationFailure) {
          emit(LoginValidationError(failure.fieldErrors));
        } else {
          emit(LoginError(failure.message));
        }
    }
  }
}
