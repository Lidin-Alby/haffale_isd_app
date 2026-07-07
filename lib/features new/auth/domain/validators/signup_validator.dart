class SignupValidationFailure {
  final Map<String, String> fieldErrors;
  const SignupValidationFailure(this.fieldErrors);
  bool get hasErrors => fieldErrors.isNotEmpty;
}

class SignupValidator {
  static String? fullName(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Full name is required' : null;

  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Phone is required';
    if (!RegExp(r'^\d{10}$').hasMatch(v.trim())) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(v.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.trim().isEmpty) return 'Password is required';
    if (v.trim().length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? ifsc(String? v) {
    if (v == null || v.trim().isEmpty) return 'IFSC is required';
    if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(v.trim())) {
      return 'Enter a valid IFSC code';
    }
    return null;
  }

  static String? required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? '$label is required' : null;

  // ---- Bulk validator: used by the Signup use case before hitting repository ----

  static SignupValidationFailure validate({
    required String fullName,
    required String phoneNo,
    required String email,
    required String password,
    required String city,
    required String district,
    required String state,
    required String shopName,
    required String bankName,
    required String accountNo,
    required String ifsc,
    required String upi,
    required String employeeId,
  }) {
    final errors = <String, String>{};

    void put(String key, String? Function() check) {
      final error = check();
      if (error != null) errors[key] = error;
    }

    put('fullName', () => SignupValidator.fullName(fullName));
    put('phoneNo', () => SignupValidator.phone(phoneNo));
    put('email', () => SignupValidator.email(email));
    put('password', () => SignupValidator.password(password));
    put('city', () => SignupValidator.required(city, 'City'));
    put('district', () => SignupValidator.required(district, 'District'));
    put('state', () => SignupValidator.required(state, 'State'));
    put('shopName', () => SignupValidator.required(shopName, 'Shop name'));
    put('bankName', () => SignupValidator.required(bankName, 'Bank name'));
    put(
      'accountNo',
      () => SignupValidator.required(accountNo, 'Account number'),
    );
    put('ifsc', () => SignupValidator.ifsc(ifsc));
    put('upi', () => SignupValidator.required(upi, 'UPI'));
    put('employeeId', () => SignupValidator.required(employeeId, 'ID'));

    return SignupValidationFailure(errors);
  }
}
