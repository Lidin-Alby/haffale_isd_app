import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/password_reset.dart';

part 'password_reset_state.dart';

class PasswordResetCubit extends Cubit<PasswordResetState> {
  final PasswordReset _passwordReset;
  PasswordResetCubit(this._passwordReset) : super(PasswordResetInitital());
  Future<void> onPasswordReset(String email) async {
    emit(PasswordResetProcessing());
    final results = await _passwordReset(email);
    switch (results) {
      case Success<void>():
        emit(PasswordResetSuccess());

      case Error<void>(:var failure):
        emit(PasswordResetError(failure.message));
    }
  }
}
