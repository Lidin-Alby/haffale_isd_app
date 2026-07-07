import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/dashboard_manager/data/datasources/manager_dashboard_remote_datasource.dart';
import 'package:isd_application/features%20new/dashboard_manager/data/repositories/manager_dashboard_repository_impl.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/repositories/manager_dashboard_repository.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/usecases/get_csv_data.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/usecases/get_manager_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/usecases/get_my_promoters.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/bloc/manager_dashboard_bloc.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/cubit/export_csv_cubit.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/cubit/my_all_promoters_cubit.dart';

initManagerDashboard(GetIt sl) {
  sl.registerLazySingleton(() => ManagerDashboardBloc(sl()));
  sl.registerLazySingleton(() => GetManagerDashboard(sl()));
  sl.registerLazySingleton<ManagerDashboardRepository>(
    () => ManagerDashboardRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<ManagerDashboardRemoteDatasource>(
    () => ManagerDashboardRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton(() => ExportCsvCubit(sl()));
  sl.registerLazySingleton(() => GetCsvData(sl()));
  sl.registerLazySingleton(() => GetMyPromoters(sl()));
  sl.registerLazySingleton(() => MyAllPromotersCubit(sl()));
}
