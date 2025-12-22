part of 'admin_dashboard_bloc.dart';

abstract class AdminDashboradState {
  final Set<UserFilter> activeFilters;
  final bool isEnd;
  final bool canScroll;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool downloading;
  final bool downloadSuccess;
  final String? downloadError;
  final MyUser? selectedUser;

  AdminDashboradState({
    this.canScroll = false,
    this.selectedUser,

    this.isEnd = false,
    this.activeFilters = const {UserFilter.employee},
    this.startDate,
    this.endDate,
    this.downloading = false,
    this.downloadSuccess = false,
    this.downloadError,
  });
}

class AdminDashboardInitial extends AdminDashboradState {}

class AdminDashboardLoading extends AdminDashboradState {}

class AdminDashboardLoaded extends AdminDashboradState {
  final List<MyUser> myUsers;

  AdminDashboardLoaded(
    this.myUsers,
    Set<UserFilter> activeFilters, {
    super.selectedUser,
    bool inEnd = false,

    super.canScroll = false,
    super.startDate,
    super.endDate,
    super.downloadError,
    super.downloadSuccess,
    super.downloading,
  }) : super(activeFilters: activeFilters, isEnd: inEnd);

  AdminDashboardLoaded copyWith({
    List<MyUser>? myUsers,
    MyUser? selectedUser,
    Set<UserFilter>? activeFilters,
    bool? inEnd,
    DateTime? startDate,
    DateTime? endDate,
    bool? downloading,
    bool? downloadSuccess,
    String? downloadError,
    bool? canScroll,
  }) {
    return AdminDashboardLoaded(
      myUsers ?? this.myUsers,
      selectedUser: selectedUser ?? this.selectedUser,
      activeFilters ?? this.activeFilters,
      inEnd: inEnd ?? isEnd,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      downloadError: downloadError,
      downloadSuccess: downloadSuccess ?? this.downloadSuccess,
      downloading: downloading ?? this.downloading,
      canScroll: canScroll ?? this.canScroll,
    );
  }
}

class AdminDashboardError extends AdminDashboradState {
  final String error;

  AdminDashboardError(this.error);
}
