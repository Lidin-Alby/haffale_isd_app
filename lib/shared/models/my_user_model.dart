import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';

class MyUserModel extends MyUser {
  MyUserModel({
    super.role,
    required super.uid,
    required super.email,
    required super.fullName,
    required super.phoneNo,
    required super.city,
    required super.district,
    required super.state,
    required super.shopName,
    required super.employeeId,
    required super.bankName,
    required super.accountNo,
    required super.ifsc,
    required super.upi,
    required super.isEmployee,
    super.bills,
    super.incentiveName,
    super.lowerCaseName,
    super.teamId,
  });

  factory MyUserModel.fromJson(json) {
    final roleString = json['role'] as String?;
    final parsedRole = Role.values.firstWhere((e) => e.name == roleString);
    return MyUserModel(
      uid: json['uid'],
      role: parsedRole,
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
      lowerCaseName: json['lowerCaseName'],
      teamId: json['teamId'],
    );
  }
  factory MyUserModel.fromEntity(MyUser user) {
    return MyUserModel(
      uid: user.uid,
      role: user.role,
      email: user.email,
      fullName: user.fullName,
      phoneNo: user.phoneNo,
      city: user.city,
      district: user.district,
      state: user.state,
      shopName: user.shopName,
      bankName: user.bankName,
      accountNo: user.accountNo,
      incentiveName: user.incentiveName,
      ifsc: user.ifsc,
      upi: user.upi,
      employeeId: user.employeeId,
      isEmployee: user.isEmployee,
      lowerCaseName: user.fullName.toLowerCase(),
      teamId: user.teamId,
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
      'role': role?.name ?? Role.user.name,
      'upi': upi,
      'isEmployee': isEmployee,
      'lowerCaseName': fullName.toLowerCase(),
      'teamId': teamId,
    };
  }

  MyUserModel copyWith({
    String? email,
    Role? role,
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
    String? teamId,
    bool? isEmployee,
    List<Bill>? bills,
  }) {
    return MyUserModel(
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
      lowerCaseName: fullName?.toLowerCase(),
      teamId: teamId,
    );
  }

  MyUser toEntity() {
    return MyUser(
      uid: uid,
      email: email,
      fullName: fullName,
      phoneNo: phoneNo,
      city: city,
      district: district,
      state: state,
      shopName: shopName,
      employeeId: employeeId,
      bankName: bankName,
      accountNo: accountNo,
      ifsc: ifsc,
      upi: upi,
      isEmployee: isEmployee,
      role: role,
      allBills: allBills,
      bills: bills,
      incentiveName: incentiveName,
      lowerCaseName: fullName.toLowerCase(),
      teamId: teamId,
    );
  }
}
