import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/shared/entities/my_user.dart';

abstract class PromotersRepository {
  Future<Result<List<MyUser>>> getAllPromoters();
}
