import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/bloc/assign_incentive_cubit.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/incentive_bloc.dart';
import 'package:isd_application/shared/widgets/my_container.dart';

class ConfirmAssignmentDialog extends StatefulWidget {
  const ConfirmAssignmentDialog({super.key});

  @override
  State<ConfirmAssignmentDialog> createState() =>
      _ConfirmAssignmentDialogState();
}

class _ConfirmAssignmentDialogState extends State<ConfirmAssignmentDialog> {
  final ValueNotifier<Incentive?> onIncentiveSelected =
      ValueNotifier<Incentive?>(null);
  late final IncentiveBloc incentiveBloc;

  @override
  void initState() {
    incentiveBloc = sl<IncentiveBloc>()..add(FetchIncentivesEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      'Assign Incentive',
                      style: myFont.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    BlocBuilder<AssignIncentiveCubit, AssignIncentiveState>(
                      builder: (context, state) {
                        return Text(
                          '${state.selectedUids.length} promoters are selected for assigning',
                        );
                      },
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                ),
              ],
            ),
            SizedBox(height: 24),
            Expanded(
              child: BlocProvider.value(
                value: incentiveBloc,
                child: BlocBuilder<IncentiveBloc, IncentiveState>(
                  builder: (context, state) {
                    switch (state) {
                      case IncentiveInitial():
                        return Center(child: Text('Not Fetched'));
                      case IncentiveLoading():
                        return Center(child: CircularProgressIndicator());
                      case IncentiveLoaded(:var incentives):
                        return ValueListenableBuilder(
                          valueListenable: onIncentiveSelected,
                          builder: (context, value, child) {
                            return RadioGroup(
                              groupValue: onIncentiveSelected.value,
                              onChanged: (value) {
                                onIncentiveSelected.value = value;
                              },
                              child: ListView.builder(
                                itemCount: incentives.length,
                                itemBuilder: (context, index) {
                                  final incentive = incentives[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: 12.0,
                                    ),
                                    child: MyContainer(
                                      padding: 0,
                                      child: RadioListTile(
                                        controlAffinity:
                                            ListTileControlAffinity.trailing,
                                        title: Text(
                                          incentive.name,
                                          style: myFont.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        value: incentive,
                                        // onFocusChange: (value) {
                                        // },
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        );
                      case IncentiveError(:var error):
                        return Center(child: Text(error!));
                    }
                  },
                ),
              ),
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ValueListenableBuilder(
                valueListenable: onIncentiveSelected,
                builder: (context, value, child) {
                  return BlocBuilder<
                    AssignIncentiveCubit,
                    AssignIncentiveState
                  >(
                    builder: (context, state) {
                      return state is AssignIncentiveProcessing
                          ? Center(child: CircularProgressIndicator())
                          : FilledButton(
                            onPressed:
                                onIncentiveSelected.value == null
                                    ? null
                                    : () {
                                      context
                                          .read<AssignIncentiveCubit>()
                                          .onAssignIncentive(
                                            onIncentiveSelected.value!.id,
                                            onIncentiveSelected.value!.name,
                                          );
                                    },
                            child: Text('Confirm'),
                          );
                    },
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel'),
              ),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
