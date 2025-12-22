part of 'user_dashboard_bloc.dart';

abstract class UserDashboardState {}

class UserDashBoardInitial extends UserDashboardState {}

class UserDetailsLoading extends UserDashboardState {}

class UserDetailsLoaded extends UserDashboardState {
  final MyUser myUser;

  UserDetailsLoaded(this.myUser);
}

class UserDetailsError extends UserDashboardState {
  final String error;

  UserDetailsError(this.error);
}
