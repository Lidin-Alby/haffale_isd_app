import 'package:isd_application/core/utils/result.dart';

abstract class AssignIncentiveRepository {
  Future<Result<String>> assignIncentive(
    List<String> uids,
    String incentiveId,
    String incentiveName,
  );
}
