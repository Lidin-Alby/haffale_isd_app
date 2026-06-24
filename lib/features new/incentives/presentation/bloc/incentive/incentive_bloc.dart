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
}
