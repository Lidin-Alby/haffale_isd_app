import 'dart:ui';

import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';

class BillStatusColors {
  // BillStatusColors._();
  static (Color fore, Color back) getColor(BillStatus status, bool isPaid) {
    if (isPaid) {
      return (Color(0xff003FB1), Color(0xffDBE1FF));
    }
    switch (status) {
      case BillStatus.pending:
        return (Color(0xff555F6D), Color(0xffD6E0F1));
      case BillStatus.approved:
        return (Color(0xff005438), Color(0xffE5F1ED));

      case BillStatus.rejected:
        return (Color(0xffBA1A1A), Color(0xffFFDAD6));
    }
  }
}
