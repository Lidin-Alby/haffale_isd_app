import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/auth/data/datasources/auth_remote_datasource.dart';
import 'package:isd_application/features%20new/auth/data/repositories/auth_repository_impl.dart';
import 'package:isd_application/features%20new/auth/domain/repositories/auth_repository.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/login.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/password_reset.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/sign_out.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/signup.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/watch_auth.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/login_cubit.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/password_reset_cubit.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/signup_cubit.dart';

void initAuth(GetIt sl) {
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  sl.registerLazySingleton(() => WatchAuth(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));

  sl.registerLazySingleton(() => AuthBloc(sl(), sl()));

  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerFactory(() => SignupCubit(sl()));
  sl.registerLazySingleton(() => Signup(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerFactory(() => PasswordResetCubit(sl()));
  sl.registerLazySingleton(() => PasswordReset(sl()));
}
