part of 'all_bill_bloc.dart';

class AllBillState {
  final bool loading;
  final bool loaded;
  final String? error;
  final List<Bill> allBills;
  final bool deleting;
  final bool deleted;
  final String? deleteError;

  AllBillState({
    this.loading = false,
    this.loaded = false,
    this.error,
    this.allBills = const [],
    this.deleting = false,
    this.deleted = false,
    this.deleteError,
  });

  AllBillState copyWith({
    bool? loading,
    bool? loaded,
    String? error,
    List<Bill>? allBills,
    bool? deleting,
    bool? deleted,
    String? deleteError,
  }) {
    return AllBillState(
      allBills: allBills ?? this.allBills,
      deleteError: deleteError ?? this.deleteError,
      deleted: deleted ?? this.deleted,
      deleting: deleting ?? this.deleting,
      error: error ?? this.error,
      loaded: loaded ?? this.loaded,
      loading: loading ?? this.loading,
    );
  }
}
