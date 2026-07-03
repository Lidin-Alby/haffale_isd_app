import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/dashboard_promoter/data/datasources/promoter_dashboard_remote_datasource.dart';
import 'package:isd_application/features%20new/dashboard_promoter/data/repositories/promoter_dashboard_repository_impl.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/repositories/promoter_dashboard_repository.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/usecases/get_promoter_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/bloc/promoter_dashboard_bloc.dart';

initPromoterDasboard(GetIt sl) {
  sl.registerLazySingleton(() => PromoterDashboardBloc(sl()));
  sl.registerLazySingleton(() => GetPromoterDashboard(sl()));
  sl.registerLazySingleton<PromoterDashboardRepository>(
    () => PromoterDashboardRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<PromoterDashboardRemoteDatasource>(
    () => PromoterDashboardRemoteDatasourceImpl(sl()),
  );
}
