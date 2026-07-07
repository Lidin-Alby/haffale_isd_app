import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/bills/data/models/bill_model.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/entites/promoter_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/entites/promoter_dsahboard_stat.dart';

abstract class PromoterDashboardRemoteDatasource {
  Future<PromoterDashboard> getPromoterDashboardData(String uid, int month);
}

class PromoterDashboardRemoteDatasourceImpl
    implements PromoterDashboardRemoteDatasource {
  final FirebaseFirestore firestore;

  PromoterDashboardRemoteDatasourceImpl(this.firestore);

  @override
  Future<PromoterDashboard> getPromoterDashboardData(
    String uid,
    int month,
  ) async {
    try {
      DateTime now = DateTime.now();
      DateTime startDate = DateTime(now.year, month, 1);
      DateTime endDate = DateTime(now.year, month + 1, 0);

      final selfQuery = firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .where('forSpot', isEqualTo: false);

      final selfDateQuery = selfQuery
          .where('soldDate', isGreaterThanOrEqualTo: startDate)
          .where('soldDate', isLessThanOrEqualTo: endDate);

      final spotQuery = firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .where('forSpot', isEqualTo: true);

      final spotDateQuery = spotQuery
          .where('soldDate', isGreaterThanOrEqualTo: startDate)
          .where('soldDate', isLessThanOrEqualTo: endDate);

      final results = await Future.wait([
        selfDateQuery.aggregate(sum('totalBillIncentive')).get(),
        selfDateQuery.aggregate(sum('totalSaleValue')).get(),
        spotDateQuery.aggregate(sum('totalBillIncentive')).get(),
        spotDateQuery.aggregate(sum('totalSaleValue')).get(),
        selfQuery
            .where('billStatus', isEqualTo: BillStatus.pending.name)
            .where('soldDate', isGreaterThanOrEqualTo: startDate)
            .where('soldDate', isLessThanOrEqualTo: endDate)
            .count()
            .get(),
        selfQuery
            .where('billStatus', isEqualTo: BillStatus.rejected.name)
            .count()
            .get(),
        selfQuery
            .where('billStatus', isEqualTo: BillStatus.approved.name)
            .count()
            .get(),
        selfQuery
            .where('billStatus', isEqualTo: BillStatus.paid.name)
            .count()
            .get(),

        // selfQuery.where('billStatus', isEqualTo: bi).count().get(),
        spotQuery
            .where('billStatus', isEqualTo: BillStatus.pending.name)
            .count()
            .get(),
        spotQuery
            .where('billStatus', isEqualTo: BillStatus.rejected.name)
            .count()
            .get(),
        spotQuery
            .where('billStatus', isEqualTo: BillStatus.approved.name)
            .count()
            .get(),
        spotQuery
            .where('billStatus', isEqualTo: BillStatus.paid.name)
            .count()
            .get(),

        // spotQuery.where('isPaid', isEqualTo: false).count().get(),
        selfDateQuery.get(),
        spotDateQuery.get(),
      ]);
      final [
        AggregateQuerySnapshot selfAllIncentiveAmtSnap,
        AggregateQuerySnapshot selfSaleValueSnap,
        AggregateQuerySnapshot spotAllIncentiveAmtSnap,
        AggregateQuerySnapshot spotSaleValueSnap,
        AggregateQuerySnapshot selfPendingCountSnap,
        AggregateQuerySnapshot selfRejectedCountSnap,
        AggregateQuerySnapshot selfApprovedCountSnap,
        AggregateQuerySnapshot selfPaidCountSnap,

        // AggregateQuerySnapshot selfunPaidCountSnap,
        AggregateQuerySnapshot spotPendingCountSnap,
        AggregateQuerySnapshot spotRejectedCountSnap,
        AggregateQuerySnapshot spotApprovedCountSnap,
        AggregateQuerySnapshot spotPaidCountSnap,

        // AggregateQuerySnapshot spotunPaidCountSnap,
        QuerySnapshot selfMonthBillsSnap,
        QuerySnapshot spotMonthBillsSnap,
      ] = results as List<dynamic>;
      PromoterDashboardStat self = PromoterDashboardStat(
        approvedCount: selfApprovedCountSnap.count ?? 0,
        paidCount: selfPaidCountSnap.count ?? 0,
        pendingCount: selfPendingCountSnap.count ?? 0,
        rejectedCount: selfRejectedCountSnap.count ?? 0,
        saleValue: (selfSaleValueSnap.getSum('totalSaleValue') ?? 0).toDouble(),
        allIncentiveAmt:
            (selfAllIncentiveAmtSnap.getSum('totalBillIncentive') ?? 0)
                .toDouble(),
        monthBills:
            selfMonthBillsSnap.docs
                .map((e) => BillModel.fromJson(e.data()))
                .toList(),
      );
      PromoterDashboardStat spot = PromoterDashboardStat(
        // unPaidCount: spotunPaidCountSnap.count ?? 0,
        approvedCount: spotApprovedCountSnap.count ?? 0,
        paidCount: spotPaidCountSnap.count ?? 0,
        pendingCount: spotPendingCountSnap.count ?? 0,
        rejectedCount: spotRejectedCountSnap.count ?? 0,
        saleValue: (spotSaleValueSnap.getSum('totalSaleValue') ?? 0).toDouble(),
        allIncentiveAmt:
            (spotAllIncentiveAmtSnap.getSum('totalBillIncentive') ?? 0)
                .toDouble(),
        monthBills:
            spotMonthBillsSnap.docs
                .map((e) => BillModel.fromJson(e.data()))
                .toList(),
      );

      return PromoterDashboard(self: self, spot: spot);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
