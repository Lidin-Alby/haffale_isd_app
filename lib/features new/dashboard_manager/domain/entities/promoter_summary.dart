import 'package:isd_application/shared/entities/my_user.dart';

class PromoterSummary {
  final MyUser myUser;
  final int pending;
  final double saleValue;

  PromoterSummary({
    required this.myUser,
    required this.pending,
    required this.saleValue,
  });
}
