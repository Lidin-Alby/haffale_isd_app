import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/entites/promoter_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_promoter/domain/usecases/get_promoter_dashboard.dart';

part 'promoter_dashboard_event.dart';
part 'promoter_dashboard_state.dart';

class PromoterDashboardBloc
    extends Bloc<PromoterDashboardEvent, PromoterDashboardState> {
  final GetPromoterDashboard getPromoterDashboard;
  PromoterDashboardBloc(this.getPromoterDashboard)
    : super(PromoterDashboardInitial()) {
    on<FetchPromoterDashboard>(_onFetchPromoterDashboard);
  }

  Future<void> _onFetchPromoterDashboard(
    FetchPromoterDashboard event,
    Emitter<PromoterDashboardState> emit,
  ) async {
    final current = state;

    if (current is PromoterDashboardLoaded) {
      emit(
        PromoterDashboardLoaded(
          promoterDashboard: current.promoterDashboard,
          isRefreshing: true,
        ),
      );
    } else {
      emit(PromoterDashboardLoading());
    }
    final result = await getPromoterDashboard(event.uid, event.month);
    switch (result) {
      case Success<PromoterDashboard>(:var data):
        emit(PromoterDashboardLoaded(promoterDashboard: data));
      case Error<PromoterDashboard>(:var failure):
        emit(PromoterDashboardError(failure.message));
    }
  }
}
