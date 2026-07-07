import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/dashboard_admin/data/datasources/dashboard_remote_datasource.dart';
import 'package:isd_application/features%20new/dashboard_admin/data/repositories/dashboard_repository_impl.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/repositories/dashboard_repository.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/usecases/get_dashboard_stats.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/bloc/dashboard_admin_bloc.dart';

void initDasboardAdmin(GetIt sl) {
  sl.registerLazySingleton(() => DashboardAdminBloc(getDashboardStats: sl()));

  sl.registerLazySingleton(() => GetDashboardStats(sl()));
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(remoteDatasource: sl()),
  );
  sl.registerLazySingleton<DashboardRemoteDatasource>(
    () => DashboardRemoteDatasourceImpl(firestore: sl()),
  );
}
