import 'package:isd_application/core/utils/result.dart';

abstract class AssignIncentiveRepository {
  Future<Result<String>> assignIncentive(String uid, String incentiveName);
}
