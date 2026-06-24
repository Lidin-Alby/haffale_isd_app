import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';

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
  final String? incentiveName;
  final String role;
  final String ifsc;
  final String upi;
  final List<Bill>? bills;
  final List<Bill>? allBills;
  final bool isEmployee;

  MyUser({
    required this.role,
    required this.uid,
    required this.email,
    required this.fullName,
    required this.phoneNo,
    required this.city,
    required this.district,
    required this.state,
    required this.shopName,
    required this.incentiveName,
    required this.employeeId,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.upi,
    this.bills,
    this.allBills,
    required this.isEmployee,
  });
}
