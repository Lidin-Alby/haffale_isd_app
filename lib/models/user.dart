import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/stats.dart';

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
  String role;
  final String ifsc;
  final String upi;
  List<Bill>? bills;
  List<Bill>? allBills;
  final bool isEmployee;
  // int? totalQty;
  // double? paidTotal;
  // double? unpaidTotal;
  // double? totalIncentive;
  Stats? stats;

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
    this.incentiveName,
    required this.employeeId,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.upi,
    this.bills,
    this.allBills,
    required this.isEmployee,
    // this.totalQty,
    // this.paidTotal,
    // this.unpaidTotal,
    // this.totalIncentive,
    this.stats,
  });

  factory MyUser.fromJson(json) {
    return MyUser(
      uid: json['uid'],
      role: json['role'],
      email: json['email'],
      fullName: json['fullName'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      city: json['city'] ?? '',
      district: json['district'] ?? '',
      state: json['state'] ?? '',
      shopName: json['shopName'] ?? '',
      bankName: json['bankName'] ?? '',
      accountNo: json['accountNo'] ?? '',
      incentiveName: json['incentiveName'] ?? '',
      ifsc: json['ifsc'] ?? '',
      upi: json['upi'] ?? '',
      employeeId: json['employeeId'] ?? '',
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
      'role': role,
      'upi': upi,
      'isEmployee': isEmployee,
    };
  }

  MyUser copyWith({
    String? email,
    String? role,
    String? fullName,
    String? phoneNo,
    String? city,
    String? district,
    String? state,
    String? shopName,
    String? employeeId,
    String? bankName,
    String? accountNo,
    String? incentiveName,
    String? ifsc,
    String? upi,
    bool? isEmployee,
    // int? totalQty,
    // double? paidTotal,
    // double? unpaidTotal,
    // double? totalIncentive,
    List<Bill>? bills,
    Stats? stats,
  }) {
    return MyUser(
      uid: uid,
      role: role ?? this.role,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNo: phoneNo ?? this.phoneNo,
      city: city ?? this.city,
      district: district ?? this.district,
      state: state ?? this.state,
      shopName: shopName ?? this.shopName,
      employeeId: employeeId ?? this.employeeId,
      bankName: bankName ?? this.bankName,
      incentiveName: incentiveName ?? this.incentiveName,
      bills: bills ?? this.bills,

      accountNo: accountNo ?? this.accountNo,
      ifsc: ifsc ?? this.ifsc,
      upi: upi ?? this.upi,
      isEmployee: isEmployee ?? this.isEmployee,
      // paidTotal: paidTotal ?? this.paidTotal,
      // unpaidTotal: unpaidTotal ?? this.unpaidTotal,
      // totalIncentive: totalIncentive ?? this.totalIncentive,
      // totalQty: totalQty ?? this.totalQty,
      stats: stats ?? this.stats,
    );
  }
}
