import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/incentive_assignment/data/datasource/assign_incentive_remote_datasource.dart';
import 'package:isd_application/features%20new/incentive_assignment/data/repositories/assign_incentive_repository_impl.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/repositories/assign_incentive_repository.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/usecases/assign_incentive.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/bloc/assign_incentive_cubit.dart';

initAssignIncentive(GetIt sl) {
  sl.registerFactory(() => AssignIncentiveCubit(sl(), sl()));
  sl.registerLazySingleton(() => AssignIncentive(sl()));
  sl.registerLazySingleton<AssignIncentiveRepository>(
    () => AssignIncentiveRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AssignIncentiveRemoteDatasource>(
    () => AssignIncentiveRemoteDatasourceImpl(sl()),
  );
}
