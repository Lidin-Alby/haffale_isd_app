import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team_management/data/datasources/team_remote_datasource.dart';
import 'package:isd_application/features%20new/team_management/data/models/team_model.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';
import 'package:isd_application/features%20new/team_management/domain/repositories/team_repository.dart';

class TeamRepositoryImpl implements TeamRepository {
  final TeamRemoteDatasource remoteDatasource;

  TeamRepositoryImpl(this.remoteDatasource);

  @override
  Future<Result<void>> assignToTeam(
    List<String> uids,
    String teamId,
    String managerName,
  ) async {
    try {
      await remoteDatasource.assignPromoterToManager(uids, teamId, managerName);
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Team>> createTeam(String uid, Team newTeam) async {
    try {
      final teamModel = TeamModel.fromEntity(newTeam);
      final team = await remoteDatasource.createTeam(uid, teamModel);
      return Success(team);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<List<Team>>> getTeams() async {
    try {
      final teams = await remoteDatasource.getTeams();
      return Success(teams);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteTeam(String teamId) async {
    try {
      await remoteDatasource.deleteTeam(teamId);
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}
