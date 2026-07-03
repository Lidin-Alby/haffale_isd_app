import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team_management/domain/repositories/team_repository.dart';

class DeleteTeam {
  final TeamRepository repository;

  DeleteTeam(this.repository);
  Future<Result<void>> call(String teamId) {
    return repository.deleteTeam(teamId);
  }
}
