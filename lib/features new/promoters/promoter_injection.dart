import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/promoters/data/datasources/promoters_remote_datasource.dart';
import 'package:isd_application/features%20new/promoters/data/repositories/promoters_repository_impl.dart';
import 'package:isd_application/features%20new/promoters/domain/repositories/promoters_repository.dart';
import 'package:isd_application/features%20new/promoters/domain/usecases/get_all_promoters.dart';
import 'package:isd_application/features%20new/promoters/presentation/bloc/promoters_bloc.dart';

initPromoters(GetIt sl) {
  sl.registerLazySingleton(() => PromotersBloc(sl()));
  sl.registerLazySingleton(() => GetAllPromoters(sl()));
  sl.registerLazySingleton<PromotersRepository>(
    () => PromotersRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<PromotersRemoteDatasource>(
    () => PromotersRemoteDatasourceImpl(sl()),
  );
}
