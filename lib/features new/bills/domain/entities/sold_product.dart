import 'package:isd_application/features%20new/bills/domain/enums/incentive_type.dart';

class SoldProduct {
  final String productName;
  final double incentiveAmt;
  final String categoryName;
  final int qty;
  final int value;
  final IncentiveType incentiveType;

  SoldProduct({
    this.incentiveType = IncentiveType.defaultAmt,
    required this.productName,
    required this.incentiveAmt,
    required this.categoryName,
    required this.qty,
    required this.value,
  });
}
