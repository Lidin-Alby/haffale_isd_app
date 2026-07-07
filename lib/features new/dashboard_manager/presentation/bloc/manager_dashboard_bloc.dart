import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/manager_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/usecases/get_manager_dashboard.dart';

part 'manager_dashboard_event.dart';
part 'manager_dashboard_state.dart';

class ManagerDashboardBloc
    extends Bloc<ManagerDashboardEvent, ManagerDashboardState> {
  final GetManagerDashboard _getManagerDashboard;
  ManagerDashboardBloc(this._getManagerDashboard)
    : super(ManagerDashboardInitial()) {
    on<FetchManagerDashboardEvent>(_onFetchManagerDashboardEvent);
  }

  Future<void> _onFetchManagerDashboardEvent(
    FetchManagerDashboardEvent event,
    Emitter<ManagerDashboardState> emit,
  ) async {
    emit(ManagerDashboardLoading());
    final results = await _getManagerDashboard(event.teamId);
    switch (results) {
      case Success<ManagerDashboard>(:var data):
        emit(ManangerDashboardLoaded(data));
      case Error<ManagerDashboard>(:var failure):
        emit(ManagerDashboardError(failure.message));
    }
  }
}
