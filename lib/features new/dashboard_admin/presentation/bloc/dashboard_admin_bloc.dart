import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/entities/dashboard_stats.dart';
import 'package:isd_application/features%20new/dashboard_admin/domain/usecases/get_dashboard_stats.dart';

part 'dashboard_admin_event.dart';
part 'dashboard_admin_state.dart';

class DashboardAdminBloc
    extends Bloc<DashboardAdminEvent, DashboardAdminState> {
  final GetDashboardStats getDashboardStats;

  DashboardAdminBloc({required this.getDashboardStats})
    : super(DashboardAdminInitial()) {
    on<FetchDashboardAdminStats>(_onFetchDashboardAdminStats);
  }
  Future<void> _onFetchDashboardAdminStats(
    FetchDashboardAdminStats event,
    Emitter<DashboardAdminState> emit,
  ) async {
    emit(DashboardAdminLoading());
    final result = await getDashboardStats();
    switch (result) {
      case Success<DashboardStats>(:final data):
        emit(DashboardAdminLoaded(dashboardStats: data));
        break;
      case Error<DashboardStats>(:final failure):
        emit(DashboardAdminError(message: failure.message));
        break;
    }
  }
}
