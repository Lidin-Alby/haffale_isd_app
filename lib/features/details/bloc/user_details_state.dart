part of 'user_details_bloc.dart';

enum BillSort { paid, date }

class UserDetailsState {
  final BillSort? activeBillSort;
  final List<Bill> bills;
  final bool saving;
  final bool success;
  final String? error;
  final bool billStatusChanging;
  final bool billStatusChangeSuccess;
  final String? billStatusChangeError;
  final Bill? selectedBill;

  UserDetailsState({
    this.selectedBill,
    this.activeBillSort,
    this.bills = const [],
    this.saving = false,
    this.success = false,
    this.error,
    this.billStatusChangeError,
    this.billStatusChangeSuccess = false,
    this.billStatusChanging = false,
  });

  UserDetailsState copyWith({
    BillSort? activeBillSort,
    Bill? selectedBill,
    List<Bill>? bills,
    bool? saving,
    bool? success,
    String? billStatusChangeError,
    bool? billStatusChangeSuccess,
    bool? billStatusChanging,
  }) {
    return UserDetailsState(
      selectedBill: selectedBill ?? this.selectedBill,
      activeBillSort: activeBillSort ?? this.activeBillSort,
      bills: bills ?? this.bills,
      saving: saving ?? this.saving,
      success: success ?? this.success,
      billStatusChangeSuccess:
          billStatusChangeSuccess ?? this.billStatusChangeSuccess,
      billStatusChanging: billStatusChanging ?? this.billStatusChanging,
    );
  }
}
