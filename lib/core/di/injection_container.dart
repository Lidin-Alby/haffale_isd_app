import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/auth/auth_injection.dart';
import 'package:isd_application/features%20new/bills/bill_injection.dart';
import 'package:isd_application/features%20new/dashboard_admin/dashboard_admin_injection.dart';
import 'package:isd_application/features%20new/dashboard_manager/manager_dashboard_injection.dart';
import 'package:isd_application/features%20new/dashboard_promoter/promoter_dashboard_injection.dart';
import 'package:isd_application/features%20new/incentive_assignment/assign_incentive_injection.dart';
import 'package:isd_application/features%20new/incentives/incentive_injection.dart';
import 'package:isd_application/features%20new/promoters/promoter_injection.dart';
import 'package:isd_application/features%20new/team_management/team_management_injection.dart';
import 'package:isd_application/features%20new/user_management/user_management_injection.dart';

final sl = GetIt.instance;
Future<void> initDependencies() async {
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => FirebaseStorage.instance);
  initDasboardAdmin(sl);
  initAuth(sl);
  initUserManagement(sl);
  initPromoterDasboard(sl);
  initIncentives(sl);
  initAssignIncentive(sl);
  initBill(sl);
  initTeamManagement(sl);
  initPromoters(sl);
  initManagerDashboard(sl);
}
