import 'package:flutter_riverpod/legacy.dart';
import 'package:isd_application/features/admin/data/filter.dart';
import 'package:isd_application/models/user.dart';

class FilterServiceNotifier extends StateNotifier<Set<Filter>> {
  FilterServiceNotifier() : super({Filter.employee});

  void addFilter(Filter newFilter) {
    state = {...state, newFilter};
  }

  void removeFilter(Filter filter) {
    final currentFilters = Set<Filter>.from(state);
    currentFilters.remove(filter);
    state = currentFilters;
  }

  bool applyFilter(MyUser user) {
    final filters = state;
    List<bool Function(MyUser)> conditions = [];
    bool matchesUserType = true;

    if (filters.contains(Filter.employee)) {
      conditions.add((user) => user.isEmployee);
    }
    if (filters.contains(Filter.promotor)) {
      conditions.add((user) => !user.isEmployee);
    }

    if (conditions.isNotEmpty) {
      matchesUserType = conditions.any((condition) => condition(user));
    }
    if (!matchesUserType) {
      return false;
    }
    bool matchesPaymentStatus = true;
    if (filters.contains(Filter.unpaid)) {
      matchesPaymentStatus = user.bills!.any((bill) => !bill.isPaid);
    }
    if (filters.contains(Filter.paid)) {
      matchesPaymentStatus = user.bills!.every((bill) => bill.isPaid);
    }
    if (!matchesPaymentStatus) {
      return false;
    }
    bool matchesApprovalStatus = true;
    if (filters.contains(Filter.approved)) {
      matchesApprovalStatus = user.bills!.any((bill) => bill.billStatus == 1);
    }
    if (filters.contains(Filter.rejected)) {
      matchesApprovalStatus = user.bills!.any((bill) => bill.billStatus == 0);
    }
    if (filters.contains(Filter.pending)) {
      matchesApprovalStatus = user.bills!.any((bill) => bill.billStatus == -1);
    }
    if (!matchesApprovalStatus) {
      return false;
    }
    return true;
  }
}
