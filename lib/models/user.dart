import 'package:isd_application/models/bill.dart';

class MyUser {
  String uid;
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
  String? incentiveName;
  final String ifsc;
  final String upi;
  List<Bill>? bills;
  final bool isEmployee;

  MyUser({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.phoneNo,
    required this.city,
    required this.district,
    required this.state,
    required this.shopName,
    this.incentiveName,
    required this.employeeId,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.upi,
    this.bills,
    required this.isEmployee,
  });

  factory MyUser.fromJson(json) {
    return MyUser(
      uid: json['uid'],
      email: json['email'],
      fullName: json['fullName'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      city: json['city'] ?? '',
      district: json['district'] ?? '',
      state: json['state'] ?? '',
      shopName: json['shopName'] ?? '',
      bankName: json['bankName'] ?? '',
      accountNo: json['accountNo'] ?? '',
      incentiveName: json['incentiveName'],
      ifsc: json['ifsc'] ?? '',
      upi: json['upi'] ?? '',
      employeeId: json['employeeId'],
      isEmployee: json['isEmployee'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'fullName': fullName,
      'phoneNo': phoneNo,
      'city': city,
      'district': district,
      'state': state,
      'shopName': shopName,
      'employeeId': employeeId,
      'incentiveName': incentiveName,
      'bankName': bankName,
      'accountNo': accountNo,
      'ifsc': ifsc,
      'role': 'user',
      'upi': upi,
      'isEmployee': isEmployee,
    };
  }
}
