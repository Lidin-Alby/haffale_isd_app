import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_incentives.dart';

part 'incentive_event.dart';
part 'incentive_state.dart';

class IncentiveBloc extends Bloc<IncentiveEvent, IncentiveState> {
  final GetIncentives getincentive;
  IncentiveBloc(this.getincentive) : super(IncentiveInitial()) {
    on<FetchIncentivesEvent>(_onFetchIncentivesEvent);
    on<AppendIncentive>(_onAppendIncentive);
    on<UpdateCategoryCount>(_onUpdateCategoryCount);
  }
  Future<void> _onFetchIncentivesEvent(
    FetchIncentivesEvent event,
    Emitter<IncentiveState> emit,
  ) async {
    emit(IncentiveLoading());
    final result = await getincentive();
    switch (result) {
      case Success<List<Incentive>>(:final data):
        emit(IncentiveLoaded(data));

      case Error<List<Incentive>>(:final failure):
        emit(IncentiveError(error: failure.message));
    }
  }

  void _onAppendIncentive(AppendIncentive event, Emitter<IncentiveState> emit) {
    final current = state;
    if (current is IncentiveLoaded) {
      emit(IncentiveLoaded([...current.incentives, event.incentive]));
    }
  }

  void _onUpdateCategoryCount(
    UpdateCategoryCount event,
    Emitter<IncentiveState> emit,
  ) {
    final current = state;
    if (current is! IncentiveLoaded) return;
    final updated =
        current.incentives.map((e) {
          if (e.id == event.incentiveId) {
            return e.copWith(categoryCount: e.categoryCount + 1);
          }
          return e;
        }).toList();

    emit(IncentiveLoaded([...updated]));
  }
}
