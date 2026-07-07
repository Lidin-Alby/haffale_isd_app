import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/auth/domain/validators/signup_validator.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';

class Signup {
  final AuthRepository authRepository;

  Signup(this.authRepository);
  Future<Result<MyUser>> call(MyUser newUser, String password) async {
    final validation = SignupValidator.validate(
      fullName: newUser.fullName,
      phoneNo: newUser.phoneNo,
      email: newUser.email,
      password: password,
      city: newUser.city,
      district: newUser.district,
      state: newUser.state,
      shopName: newUser.shopName,
      bankName: newUser.bankName,
      accountNo: newUser.accountNo,
      ifsc: newUser.ifsc,
      upi: newUser.upi,
      employeeId: newUser.employeeId,
    );
    if (validation.hasErrors) {
      return Error(ValidationFailure(validation.fieldErrors));
    }
    return await authRepository.signup(newUser, password);
  }
}
