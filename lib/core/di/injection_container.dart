import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/dashboard_admin/dashboard_admin_injection.dart';

final sl = GetIt.instance;
Future<void> initDependencies() async {
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  initDasboardAdmin(sl);
}
