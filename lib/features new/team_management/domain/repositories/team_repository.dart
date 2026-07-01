import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';

abstract class TeamRepository {
  Future<Result<void>> assignToTeam(List<String> uids, String teamId);
  Future<Result<Team>> createTeam(Team newTeam);
}
