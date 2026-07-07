import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/bills/data/models/bill_model.dart';
import 'package:isd_application/features%20new/dashboard_manager/data/models/manager_dashboard_model.dart';
import 'package:isd_application/features%20new/dashboard_manager/data/models/promoter_summary_model.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/csv_structure.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/models/my_user_model.dart';

abstract class ManagerDashboardRemoteDatasource {
  Future<ManagerDashboardModel> getManagerDashboard(String teamId);
  Future<List<CsvStructure>> getCSVData(
    String teamId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<List<PromoterSummaryModel>> getMyPromoters(String teamId);
}

class ManagerDashboardRemoteDatasourceImpl
    implements ManagerDashboardRemoteDatasource {
  final FirebaseFirestore firestore;

  ManagerDashboardRemoteDatasourceImpl(this.firestore);
  @override
  Future<ManagerDashboardModel> getManagerDashboard(String teamId) async {
    try {
      final promotersSnapshot =
          await firestore
              .collection('users')
              .where('teamId', isEqualTo: teamId)
              .where('role', isEqualTo: 'user')
              .limit(10)
              .get();

      List<PromoterSummaryModel> promoterSummaries = await Future.wait(
        promotersSnapshot.docs.map((doc) async {
          final salesRef = doc.reference.collection('sales');
          final totalSaleValueSnap =
              await salesRef.aggregate(sum('totalSaleValue')).get();
          final pendingSnap =
              await salesRef
                  .where('billStatus', isEqualTo: 'pending')
                  .count()
                  .get();
          final userSale = totalSaleValueSnap.getSum('totalSaleValue') ?? 0;
          final userPending = pendingSnap.count ?? 0;
          return PromoterSummaryModel(
            myUser: MyUserModel.fromJson(doc.data()),
            pending: userPending,
            saleValue: userSale,
          );
        }),
      );
      double totalSale = 0;
      int totalPending = 0;
      for (final summary in promoterSummaries) {
        totalSale += summary.saleValue;
        totalPending += summary.pending;
      }
      return ManagerDashboardModel(
        totalValue: totalSale,
        pending: totalPending,
        promoters: promoterSummaries,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<CsvStructure>> getCSVData(
    String teamId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final usersSnap =
          await firestore
              .collection('users')
              .where('role', isEqualTo: Role.user.name)
              .where('teamId', isEqualTo: teamId)
              .get();
      final data = await Future.wait(
        usersSnap.docs.map((user) async {
          final billSnap =
              await user.reference
                  .collection('sales')
                  .where(
                    'soldDate',
                    isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
                    isLessThanOrEqualTo: Timestamp.fromDate(endDate),
                  )
                  .get();
          return CsvStructure(
            myUser: MyUserModel.fromJson(user.data()),
            bills:
                billSnap.docs.map((e) => BillModel.fromJson(e.data())).toList(),
          );
        }),
      );
      return data;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<PromoterSummaryModel>> getMyPromoters(String teamId) async {
    try {
      final promotersSnapshot =
          await firestore
              .collection('users')
              .where('teamId', isEqualTo: teamId)
              .where('role', isEqualTo: 'user')
              .limit(10)
              .get();

      List<PromoterSummaryModel> promoterSummaries = await Future.wait(
        promotersSnapshot.docs.map((doc) async {
          final salesRef = doc.reference.collection('sales');
          final totalSaleValueSnap =
              await salesRef.aggregate(sum('totalSaleValue')).get();
          final pendingSnap =
              await salesRef
                  .where('billStatus', isEqualTo: 'pending')
                  .count()
                  .get();
          final userSale = totalSaleValueSnap.getSum('totalSaleValue') ?? 0;
          final userPending = pendingSnap.count ?? 0;
          return PromoterSummaryModel(
            myUser: MyUserModel.fromJson(doc.data()),
            pending: userPending,
            saleValue: userSale,
          );
        }),
      );
      return promoterSummaries;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
