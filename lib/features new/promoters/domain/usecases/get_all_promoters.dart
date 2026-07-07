import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/promoters/domain/repositories/promoters_repository.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class GetAllPromoters {
  final PromotersRepository repository;

  GetAllPromoters(this.repository);
  Future<Result<List<MyUser>>> call() {
    return repository.getAllPromoters();
  }
}
