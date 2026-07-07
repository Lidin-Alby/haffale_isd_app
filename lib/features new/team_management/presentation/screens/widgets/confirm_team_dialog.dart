import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';
import 'package:isd_application/features%20new/team_management/presentation/bloc/team_bloc.dart';
import 'package:isd_application/features%20new/team_management/presentation/cubit/assign_to_team_cubit.dart';
import 'package:isd_application/shared/widgets/my_container.dart';

class ConfirmTeamDialog extends StatefulWidget {
  const ConfirmTeamDialog({super.key});

  @override
  State<ConfirmTeamDialog> createState() => _ConfirmTeamDialogState();
}

class _ConfirmTeamDialogState extends State<ConfirmTeamDialog> {
  final ValueNotifier<Team?> onTeamSelected = ValueNotifier<Team?>(null);
  late final TeamBloc teamBloc;

  @override
  void initState() {
    teamBloc = sl<TeamBloc>()..add(FetchTeamsEvent());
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
                    BlocBuilder<AssignToTeamCubit, AssignToTeamState>(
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
                value: teamBloc,
                child: BlocBuilder<TeamBloc, TeamState>(
                  builder: (context, state) {
                    switch (state) {
                      case TeamInitial():
                        return Text('Not fetched');
                      case TeamsLoading():
                        return Center(child: CircularProgressIndicator());
                      case TeamsLoaded(:var teams):
                        if (teams.isEmpty) {
                          return Center(
                            child: Text(
                              textAlign: TextAlign.center,
                              'No teams created.\nGo to All Users, change to manager to create a team.',
                            ),
                          );
                        }
                        return ValueListenableBuilder(
                          valueListenable: onTeamSelected,
                          builder: (context, value, child) {
                            return RadioGroup(
                              groupValue: onTeamSelected.value,
                              onChanged: (value) {
                                onTeamSelected.value = value;
                              },
                              child: ListView.builder(
                                itemCount: teams.length,
                                itemBuilder: (context, index) {
                                  final team = teams[index];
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
                                          team.managerName,
                                          style: myFont.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        value: team,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        );

                      case TeamLoadError(:var error):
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
                valueListenable: onTeamSelected,
                builder: (context, value, child) {
                  return BlocBuilder<AssignToTeamCubit, AssignToTeamState>(
                    builder: (context, state) {
                      return state is AssignToTeamProcessing
                          ? Center(child: CircularProgressIndicator())
                          : FilledButton(
                            onPressed:
                                onTeamSelected.value == null
                                    ? null
                                    : () {
                                      context
                                          .read<AssignToTeamCubit>()
                                          .onConfirmTeamAssignment(
                                            onTeamSelected.value!.id,
                                            onTeamSelected.value!.managerName,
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
    //  BlocProvider(
    //   create: (context) => sl<TeamBloc>()..add(FetchTeamsEvent()),
    //   child:

    // );
  }
}
