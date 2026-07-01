import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentive_assignment/domain/usecases/get_all_promoters.dart';
import 'package:isd_application/shared/entities/my_user.dart';

part 'promoters_event.dart';
part 'promoters_state.dart';

class PromotersBloc extends Bloc<PromotersEvent, PromotersState> {
  final GetAllPromoters _getAllPromoters;
  PromotersBloc(this._getAllPromoters) : super(PromotersInitial()) {
    on<FetchPromotersEvent>(_onFetchPromotersEvent);
    on<SortListEvent>(_onSortListEvent);
  }
  Future<void> _onFetchPromotersEvent(
    FetchPromotersEvent event,
    Emitter<PromotersState> emit,
  ) async {
    emit(PromotersLoading());
    final results = await _getAllPromoters();
    switch (results) {
      case Success<List<MyUser>>(:var data):
        emit(PromotersLoaded(data));
      case Error<List<MyUser>>(:var failure):
        emit(PromotersLoadError(failure.message));
    }
  }

  _onSortListEvent(SortListEvent event, Emitter<PromotersState> emit) {
    final current = state;
    if (current is! PromotersLoaded) return;
    final updated = [...current.promoters];
    final promotor = event.promoter;

    updated.removeWhere((element) => element.uid == promotor.uid);
    updated.insert(0, promotor);
    emit(PromotersLoaded(updated));
  }
}
