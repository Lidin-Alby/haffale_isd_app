part of 'user_dashboard_bloc.dart';

abstract class UserDashboardEvent {}

class FetchUserDetailsEvent extends UserDashboardEvent {}

class AddNewBillEvent extends UserDashboardEvent {
  final Bill bill;

  AddNewBillEvent(this.bill);
}

class UpdateDeleteBillEvent extends UserDashboardEvent {
  final Bill bill;

  UpdateDeleteBillEvent(this.bill);
}
