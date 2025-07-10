import 'package:isd_application/models/sold_product.dart';

class MyUser {
  final String email;
  final String fullName;
  final String phoneNo;
  final String address;
  final String shopName;
  final String? employeeId;
  final String bankName;
  final String accountNo;
  final String? incentiveName;
  final String ifsc;
  final String upi;
  final List<SoldProduct>? soldProducts;
  // final bool isEmployee;

  MyUser({
    required this.email,
    required this.fullName,
    required this.phoneNo,
    required this.address,
    required this.shopName,
    this.incentiveName,
    this.employeeId,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.upi,
    this.soldProducts,
    // required this.isEmployee,
  });

  factory MyUser.fromJson(json) {
    List soldProducts = json['soldProducts'] ?? [];
    return MyUser(
      email: json['email'],
      fullName: json['fullName'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      address: json['address'] ?? '',
      shopName: json['shopName'] ?? '',
      bankName: json['bankName'] ?? '',
      accountNo: json['accountNo'] ?? '',
      incentiveName: json['incentiveName'],
      ifsc: json['ifsc'] ?? '',
      upi: json['upi'] ?? '',
      employeeId: json['employeeId'],
      soldProducts:
          soldProducts.map((json) => SoldProduct.fromJson(json)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'fullName': fullName,
      'phoneNo': phoneNo,
      'address': address,
      'shopName': shopName,
      'employeeId': employeeId,
      'incentiveName': incentiveName,
      'bankName': bankName,
      'accountNo': accountNo,
      'ifsc': ifsc,
      'role': 'user',
      'upi': upi,
      'soldProducts': soldProducts?.map((product) => product.toJson()).toList(),
    };
  }
}
