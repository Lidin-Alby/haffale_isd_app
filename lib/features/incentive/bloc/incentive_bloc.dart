import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/incentive_service.dart';
part 'incentive_event.dart';
part 'incentive_state.dart';

class IncentiveBloc extends Bloc<IncentiveEvent, IncentiveState> {
  final IncentiveService _incentiveService = IncentiveService();
  final AdminDashboardBloc _adminDashboardBloc;
  IncentiveBloc(this._adminDashboardBloc)
    : super(IncentiveState(incentives: [])) {
    on<FetchIncentivesEvent>((event, emit) async {
      try {
        emit(state.copyWith(loading: true));
        final incentives = await _incentiveService.getAllIncentives();
        emit(
          state.copyWith(incentives: incentives, loaded: true, loading: false),
        );
      } on FirebaseException catch (e) {
        emit(state.copyWith(error: e.message));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });

    on<SelectIncentiveEvent>((event, emit) {
      emit(state.copyWith(selectedIncentive: event.incentiveTitle));
      print(state.selectedIncentive);
    });

    on<NewIncentiveEvent>((event, emit) async {
      try {
        emit(state.copyWith(saving: true));
        await _incentiveService.addNewIncentive(
          event.incentive,
          event.oldIncentiveTitle,
        );

        emit(
          state.copyWith(
            saved: true,
            incentives: [...state.incentives, event.incentive],
            saving: false,
          ),
        );
      } on FirebaseException catch (e) {
        emit(state.copyWith(saving: false, saveError: e.message));
      } catch (e) {
        emit(state.copyWith(saving: false, saveError: e.toString()));
      }
    });

    on<OnDeleteIncentiveEvent>((event, emit) async {
      emit(state.copyWith(deleting: true));
      try {
        await _incentiveService.deleteIncentive(event.incentiveTitle);
        final updated = [...state.incentives];
        updated.removeWhere(
          (element) => element.incentiveTitle == event.incentiveTitle,
        );
        emit(
          state.copyWith(
            incentives: updated,
            deleting: false,
            deleted: true,
            // selectedIncentive: null,
          ),
        );
      } on FirebaseException catch (e) {
        emit(state.copyWith(deleteError: e.message, deleting: false));
      } catch (e) {
        emit(state.copyWith(deleteError: e.toString(), deleting: false));
      }
    });

    on<AssignIncentiveEvent>((event, emit) async {
      final incentives = event.incentives;
      try {
        final myUser = event.myUser;
        emit(AssignIncentiveState(incentives: incentives, assigning: true));

        await _incentiveService.assignInentive(myUser.uid, event.incentiveName);
        final updatedUser = myUser.copyWith(incentiveName: event.incentiveName);
        _adminDashboardBloc.add(UpdateUserAndListEvent(updatedUser));
        emit(AssignIncentiveState(incentives: incentives, assignSuccess: true));
      } on FirebaseException catch (e) {
        emit(
          AssignIncentiveState(incentives: incentives, assignError: e.message),
        );
      } catch (e) {
        emit(
          AssignIncentiveState(
            incentives: incentives,
            assignError: e.toString(),
          ),
        );
      }
    });
  }
}
