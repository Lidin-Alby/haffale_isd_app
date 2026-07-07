import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/team_management/data/datasources/team_remote_datasource.dart';
import 'package:isd_application/features%20new/team_management/data/repositories/team_repository_impl.dart';
import 'package:isd_application/features%20new/team_management/domain/repositories/team_repository.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/assign_to_team.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/create_team.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/delete_team.dart';
import 'package:isd_application/features%20new/team_management/domain/usecases/get_teams.dart';
import 'package:isd_application/features%20new/team_management/presentation/bloc/team_bloc.dart';
import 'package:isd_application/features%20new/team_management/presentation/cubit/assign_to_team_cubit.dart';

initTeamManagement(GetIt sl) {
  sl.registerLazySingleton(() => CreateTeam(sl()));
  sl.registerFactory(() => TeamBloc(sl(), sl(), sl()));
  sl.registerLazySingleton(() => DeleteTeam(sl()));
  sl.registerLazySingleton(() => GetTeams(sl()));
  sl.registerLazySingleton<TeamRepository>(() => TeamRepositoryImpl(sl()));
  sl.registerLazySingleton<TeamRemoteDatasource>(
    () => TeamRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton(() => AssignToTeam(sl()));
  sl.registerFactory(() => AssignToTeamCubit(sl(), sl()));
}
