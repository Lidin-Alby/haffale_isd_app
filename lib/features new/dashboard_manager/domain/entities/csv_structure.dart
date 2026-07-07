import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class CsvStructure {
  final MyUser myUser;
  final List<Bill> bills;

  CsvStructure({required this.myUser, required this.bills});
}
