import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_incentive.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/incentive_bloc.dart';

part 'add_incentive_state.dart';

class AddIncentiveCubit extends Cubit<AddIncentiveState> {
  final AddIncentive _addIncentive;
  final IncentiveBloc _incentiveBloc;

  AddIncentiveCubit(this._addIncentive, this._incentiveBloc)
    : super(AddIncentiveInitial());
  void onAddIncentive(Incentive incentive) async {
    emit(AddIncentiveProcessing());
    final results = await _addIncentive(incentive);
    switch (results) {
      case Success<Incentive>(:var data):
        emit(AddIncentiveSucess(data));
        _incentiveBloc.add(AppendIncentive(data));

      case Error<Incentive>(:var failure):
        emit(AddIncentiveError(failure.message));
    }
  }
}
