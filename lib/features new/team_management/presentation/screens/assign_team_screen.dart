import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/screens/widgets/promoter_with_checkbox.dart';
import 'package:isd_application/features%20new/promoters/presentation/bloc/promoters_bloc.dart';
import 'package:isd_application/features%20new/team_management/presentation/cubit/assign_to_team_cubit.dart';
import 'package:isd_application/features%20new/team_management/presentation/screens/widgets/confirm_team_dialog.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class AssignTeamScreen extends StatefulWidget {
  const AssignTeamScreen({super.key});

  @override
  State<AssignTeamScreen> createState() => _AssignTeamScreenState();
}

class _AssignTeamScreenState extends State<AssignTeamScreen> {
  ValueNotifier<String> searchQueryNotifier = ValueNotifier('');
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AssignToTeamCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text('Assign Team')),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select promoters to add and remove'),
              SizedBox(height: 24),
              Expanded(
                child: Column(
                  spacing: 24,
                  children: [
                    MyTextField(
                      placeholder: 'Search promoters',
                      icon: Icon(Icons.search),
                      onChanged: (value) {
                        print(value);
                        searchQueryNotifier.value = value;
                      },
                    ),
                    Expanded(
                      child: BlocProvider.value(
                        value: sl<PromotersBloc>()..add(FetchPromotersEvent()),
                        child: BlocBuilder<PromotersBloc, PromotersState>(
                          builder: (context, st) {
                            switch (st) {
                              case PromotersInitial():
                                return Text('Not fetched');
                              case PromotersLoading():
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              case PromotersLoaded(:var promoters):
                                return ValueListenableBuilder(
                                  valueListenable: searchQueryNotifier,
                                  builder: (context, value, child) {
                                    final filtered =
                                        promoters
                                            .where(
                                              (element) => element
                                                  .lowerCaseName!
                                                  .contains(value),
                                            )
                                            .toList();

                                    return BlocBuilder<
                                      AssignToTeamCubit,
                                      AssignToTeamState
                                    >(
                                      builder: (context, state) {
                                        final selectedUids = state.selectedUids;
                                        filtered.sort((a, b) {
                                          bool hasA = selectedUids.contains(
                                            a.uid,
                                          );
                                          bool hasB = selectedUids.contains(
                                            b.uid,
                                          );
                                          if (hasA && !hasB) return -1;
                                          if (hasB && !hasA) return 1;
                                          return 0;
                                        });
                                        if (filtered.isEmpty) {
                                          return Center(
                                            child: Text('No users Found'),
                                          );
                                        }

                                        return ListView.builder(
                                          itemCount: filtered.length,
                                          itemBuilder: (context, index) {
                                            final promoter = filtered[index];
                                            return PromoterWithCheckbox(
                                              key: ValueKey(promoter.uid),
                                              promoter: promoter,
                                              assignedValue:
                                                  promoter.managerName,
                                              icon: Icons.person_outline,
                                              selected: state.selectedUids
                                                  .contains(promoter.uid),
                                              onChanged: (value) {
                                                context
                                                    .read<AssignToTeamCubit>()
                                                    .toggle(promoter.uid);
                                              },
                                            );
                                          },
                                        );
                                      },
                                    );
                                  },
                                );

                              case PromotersLoadError(:var error):
                                return Center(child: Text(error!));
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // SizedBox(height: 100),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                spreadRadius: 4,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: BlocBuilder<AssignToTeamCubit, AssignToTeamState>(
            builder:
                (context, state) => SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: FilledButton.icon(
                      icon: Icon(Icons.arrow_forward),
                      iconAlignment: IconAlignment.end,
                      onPressed:
                          state.selectedUids.isEmpty
                              ? null
                              : () => showModalBottomSheet(
                                context: context,
                                builder:
                                    (_) => BlocProvider.value(
                                      value: context.read<AssignToTeamCubit>(),
                                      child: ConfirmTeamDialog(),
                                    ),
                              ),
                      label: Text('Assign Manager'),
                    ),
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
