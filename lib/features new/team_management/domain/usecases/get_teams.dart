import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';
import 'package:isd_application/features%20new/team_management/domain/repositories/team_repository.dart';

class GetTeams {
  final TeamRepository repository;

  GetTeams(this.repository);
  Future<Result<List<Team>>> call() {
    return repository.getTeams();
  }
}
