import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/promoter_summary.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/usecases/get_my_promoters.dart';

part 'my_all_promoters_state.dart';

class MyAllPromotersCubit extends Cubit<MyAllPromotersState> {
  final GetMyPromoters _getMyPromoters;
  MyAllPromotersCubit(this._getMyPromoters) : super(MyAllPromotersInitial());

  Future<void> fetchMyPromoters(String teamId) async {
    emit(MyAllPromotersLoading());
    final results = await _getMyPromoters(teamId);
    switch (results) {
      case Success<List<PromoterSummary>>(:var data):
        emit(MyAllPromotersLoaded(data));
      case Error<List<PromoterSummary>>(:var failure):
        emit(MyAllPromotersError(failure.message));
    }
  }
}
