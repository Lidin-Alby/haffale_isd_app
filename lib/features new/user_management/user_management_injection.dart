import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/user_management/data/datasources/user_management_remote_datasource.dart';
import 'package:isd_application/features%20new/user_management/data/repositories/user_management_repository_impl.dart';
import 'package:isd_application/features%20new/user_management/domain/repositories/user_management_repository.dart';
import 'package:isd_application/features%20new/user_management/domain/usecases/get_all_users.dart';
import 'package:isd_application/features%20new/user_management/domain/usecases/update_user_role.dart';
import 'package:isd_application/features%20new/user_management/presentation/bloc/user_management_bloc.dart';

void initUserManagement(GetIt sl) {
  sl.registerFactory(() => UserManagementBloc(sl(), sl(), sl(), sl()));
  sl.registerLazySingleton(() => UpdateUserRole(sl()));
  sl.registerLazySingleton<UserManagementRepository>(
    () => UserManagementRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<UserManagementRemoteDatasource>(
    () => UserManagementRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton(() => GetAllUsers(sl()));
}
