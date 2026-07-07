import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/signup.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final Signup signup;
  SignupCubit(this.signup) : super(SignupInitial());
  Future<void> onSignupSubmit(MyUser myUser, String password) async {
    emit(SignupLoading());
    final results = await signup(myUser, password);
    switch (results) {
      case Success<MyUser>(:final data):
        emit(SignupSuccess(myUser: data));
      case Error<MyUser>(:var failure):
        if (failure is ValidationFailure) {
          emit(SignupValidationError(failure.fieldErrors));
        } else {
          emit(SignupError(failure.message));
        }
    }
  }
}
