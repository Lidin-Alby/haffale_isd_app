import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';

enum Role { user(), admin, manager }

class MyUser {
  final String uid;
  final String email;
  final String fullName;
  final String phoneNo;
  final String city;
  final String district;
  final String state;
  final String shopName;
  final String employeeId;
  final String bankName;
  final String accountNo;
  final String? incentiveId;
  final Role? role;
  final String ifsc;
  final String upi;
  // final List<Bill>? bills;
  final bool isEmployee;
  final String? lowerCaseName;
  final String? teamId;
  final String? incentiveName;
  final String? managerName;

  MyUser({
    this.role = Role.user,
    required this.uid,
    required this.email,
    required this.fullName,
    required this.phoneNo,
    required this.city,
    required this.district,
    required this.state,
    required this.shopName,
    this.incentiveId,
    required this.employeeId,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.upi,
    // this.bills,
    required this.isEmployee,
    this.lowerCaseName,
    this.teamId,
    this.incentiveName,
    this.managerName,
  });

  MyUser copyWith({
    String? email,
    String? fullName,
    String? phoneNo,
    String? city,
    String? district,
    String? state,
    String? shopName,
    String? employeeId,
    String? bankName,
    String? accountNo,
    String? incentiveId,
    Role? role,
    String? ifsc,
    String? upi,
    List<Bill>? bills,
    String? teamId,
    bool? isEmployee,
    String? incentiveName,
    String? managerName,
  }) {
    return MyUser(
      uid: uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNo: phoneNo ?? this.phoneNo,
      city: city ?? this.city,
      district: district ?? this.district,
      state: state ?? this.state,
      shopName: shopName ?? this.shopName,
      employeeId: employeeId ?? this.employeeId,
      bankName: bankName ?? this.bankName,
      accountNo: accountNo ?? this.accountNo,
      ifsc: ifsc ?? this.ifsc,
      upi: upi ?? this.upi,
      isEmployee: isEmployee ?? this.isEmployee,
      incentiveId: incentiveId ?? this.incentiveId,
      role: role ?? this.role,
      // bills: bills ?? this.bills,
      lowerCaseName: fullName?.toLowerCase(),
      teamId: teamId ?? this.teamId,
      incentiveName: incentiveName ?? this.incentiveName,
      managerName: managerName ?? this.managerName,
    );
  }
}
