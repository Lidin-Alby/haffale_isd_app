import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/shared/entities/my_user.dart';

abstract class AssignIncentiveRepository {
  Future<Result<String>> assignIncentive(
    List<String> uids,
    String incentiveName,
  );
  Future<Result<List<MyUser>>> getAllPromoters();
}
