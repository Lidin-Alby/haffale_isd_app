part of 'admin_dashboard_bloc.dart';

sealed class AdminDashboardEvent {}

class FetchAllUsersEvent extends AdminDashboardEvent {}

class OnFilterChangeEvent extends AdminDashboardEvent {
  final UserFilter filter;

  OnFilterChangeEvent(this.filter);
}

class OnscrollEndEvent extends AdminDashboardEvent {
  final bool isEnd;

  OnscrollEndEvent(this.isEnd);
}

class UpdateUserAndListEvent extends AdminDashboardEvent {
  final MyUser updatedUser;

  UpdateUserAndListEvent(this.updatedUser);
}

class OnDateSelectEvent extends AdminDashboardEvent {
  final DateTime dateTime;
  final bool start;

  OnDateSelectEvent(this.dateTime, this.start);
}

class DownloadCSVEvent extends AdminDashboardEvent {
  final DateTime startDate;
  final DateTime endDate;

  DownloadCSVEvent(this.startDate, this.endDate);
}

class CanScollEvent extends AdminDashboardEvent {
  final bool canScroll;

  CanScollEvent(this.canScroll);
}

class OnSelectedUser extends AdminDashboardEvent {
  final MyUser myUser;

  OnSelectedUser(this.myUser);
}
