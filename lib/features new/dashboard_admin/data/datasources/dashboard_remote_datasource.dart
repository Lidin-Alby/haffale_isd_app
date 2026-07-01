import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/dashboard_admin/data/models/dashboard_stats_model.dart';

abstract class DashboardRemoteDatasource {
  Future<DashboardStatsModel> getDashboardStats();
}

class DashboardRemoteDatasourceImpl implements DashboardRemoteDatasource {
  final FirebaseFirestore firestore;

  DashboardRemoteDatasourceImpl({required this.firestore});
  @override
  Future<DashboardStatsModel> getDashboardStats() async {
    try {
      final results = await Future.wait([
        firestore
            .collection('users')
            .where('role', isEqualTo: 'promoter')
            .count()
            .get(),
        firestore
            .collection('users')
            .where('role', isEqualTo: 'manager')
            .count()
            .get(),
        firestore.collection('users').count().get(),
      ]);
      return DashboardStatsModel(
        totalPromoters: results[0].count ?? 0,
        totalManagers: results[1].count ?? 0,
        allUsersCount: results[2].count ?? 0,
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
