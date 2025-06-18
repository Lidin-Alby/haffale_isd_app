class User {
  final String email;
  final String fullName;
  final String phoneNo;
  final String address;
  final String shopName;
  final String? employeeId;
  final String bankName;
  final String accountNo;
  final String ifsc;
  final String upi;
  // final bool isEmployee;

  User({
    required this.email,
    required this.fullName,
    required this.phoneNo,
    required this.address,
    required this.shopName,
    this.employeeId,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.upi,
    // required this.isEmployee,
  });

  factory User.fromJson(json) {
    return User(
      email: json['email'],
      fullName: json['fullName'],
      phoneNo: json['phoneNo'],
      address: json['address'],
      shopName: json['shopName'],
      bankName: json['bankName'],
      accountNo: json['accountNo'],
      ifsc: json['ifsc'],
      upi: json['upi'],
      employeeId: json['employeeId'],
      // isEmployee: json['isEmployee'],
    );
  }
}
