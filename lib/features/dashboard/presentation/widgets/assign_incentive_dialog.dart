import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/user.dart';

class AssignIncentiveDialog extends StatelessWidget {
  const AssignIncentiveDialog({super.key, required this.myUser});
  final MyUser myUser;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: BlocBuilder<IncentiveBloc, IncentiveState>(
        builder: (context, state) {
          if (state.loaded) {
            final incentives = state.incentives;
            return incentives.isEmpty
                ? Text('No incentive available', textAlign: TextAlign.center)
                : Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (Incentive i in incentives)
                      FilterChip(
                        label: Text(i.incentiveTitle),
                        onSelected: (_) {
                          Navigator.pop(context);
                          context.read<IncentiveBloc>().add(
                            AssignIncentiveEvent(
                              incentives,
                              myUser,
                              i.incentiveTitle,
                            ),
                          );
                        },
                      ),
                  ],
                );
          }
          if (state.error != null) {
            Text('error:${state.error}');
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [CircularProgressIndicator()],
          );
        },
      ),
    );
  }
}
