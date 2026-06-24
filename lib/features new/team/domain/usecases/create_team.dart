import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team/domain/entities/team.dart';
import 'package:isd_application/features%20new/team/domain/repositories/team_repository.dart';

class CreateTeam {
  final TeamRepository repository;

  CreateTeam(this.repository);
  Future<Result<Team>> call(Team newTeam) {
    return repository.createTeam(newTeam);
  }
}
