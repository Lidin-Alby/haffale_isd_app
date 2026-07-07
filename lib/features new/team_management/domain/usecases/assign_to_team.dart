import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team_management/domain/repositories/team_repository.dart';

class AssignToTeam {
  final TeamRepository repository;

  AssignToTeam(this.repository);
  Future<Result<void>> call(
    List<String> uids,
    String teamId,
    String managerName,
  ) {
    return repository.assignToTeam(uids, teamId, managerName);
  }
}
