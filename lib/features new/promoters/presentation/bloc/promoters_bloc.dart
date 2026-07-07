import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/promoters/domain/usecases/get_all_promoters.dart';
import 'package:isd_application/shared/entities/my_user.dart';

part 'promoters_event.dart';
part 'promoters_state.dart';

class PromotersBloc extends Bloc<PromotersEvent, PromotersState> {
  final GetAllPromoters _getAllPromoters;
  PromotersBloc(this._getAllPromoters) : super(PromotersInitial()) {
    on<FetchPromotersEvent>(_onFetchPromotersEvent);
    on<UpdateIncentiveEvent>(_onUpdateIncentiveEvent);
    on<UpdateTeamEvent>(_onUpdateTeamEvent);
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

  void _onUpdateIncentiveEvent(
    UpdateIncentiveEvent event,
    Emitter<PromotersState> emit,
  ) {
    final current = state;
    if (current is! PromotersLoaded) return;
    final updated =
        current.promoters.map((element) {
          if (event.uids.contains(element.uid)) {
            return element.copyWith(
              incentiveId: event.incentiveId,
              incentiveName: event.incentiveName,
            );
          }
          return element;
        }).toList();
    emit(PromotersLoaded([...updated]));
  }

  void _onUpdateTeamEvent(UpdateTeamEvent event, Emitter<PromotersState> emit) {
    final current = state;
    if (current is! PromotersLoaded) return;
    final updated =
        current.promoters.map((element) {
          if (event.uids.contains(element.uid)) {
            return element.copyWith(
              teamId: event.teamId,
              managerName: event.managerName,
            );
          }
          return element;
        }).toList();
    emit(PromotersLoaded(updated));
  }
}
