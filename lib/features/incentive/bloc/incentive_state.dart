part of 'incentive_bloc.dart';

class IncentiveState {
  final List<Incentive> incentives;
  final String? selectedIncentive;
  final String? error;
  final bool loading;
  final bool loaded;
  final bool saving;
  final bool saved;
  final String? saveError;
  final bool deleting;
  final bool deleted;
  final String? deleteError;

  IncentiveState({
    this.error,
    this.loading = false,
    this.loaded = false,
    required this.incentives,
    this.selectedIncentive,
    this.saving = false,
    this.saved = false,
    this.saveError,
    this.deleting = false,
    this.deleted = false,
    this.deleteError,
  });

  IncentiveState copyWith({
    List<Incentive>? incentives,
    String? selectedIncentive,
    bool? loading,
    bool? loaded,
    String? error,
    bool? saving,
    bool? saved,
    String? saveError,
    bool? deleting,
    bool? deleted,
    String? deleteError,
  }) {
    return IncentiveState(
      incentives: incentives ?? this.incentives,
      selectedIncentive: selectedIncentive,
      loaded: loaded ?? this.loaded,
      loading: loading ?? this.loading,
      error: error,
      saveError: saveError,
      saved: saved ?? this.saved,
      saving: saving ?? this.saving,
      deleteError: deleteError,
      deleted: deleted ?? this.deleted,
      deleting: deleting ?? this.deleting,
    );
  }
}

class AssignIncentiveState extends IncentiveState {
  final bool assigning;
  final bool assignSuccess;
  final String? assignError;
  AssignIncentiveState({
    required super.incentives,
    this.assigning = false,
    this.assignSuccess = false,
    this.assignError,
  });
}
