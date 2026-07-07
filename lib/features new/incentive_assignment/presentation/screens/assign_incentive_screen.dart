import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/bloc/assign_incentive_cubit.dart';
import 'package:isd_application/features%20new/promoters/presentation/bloc/promoters_bloc.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/screens/widgets/confirm_assignment_dialog.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/screens/widgets/promoter_with_checkbox.dart';

class AssignIncentiveScreen extends StatefulWidget {
  const AssignIncentiveScreen({super.key});

  @override
  State<AssignIncentiveScreen> createState() => _AssignIncentiveScreenState();
}

class _AssignIncentiveScreenState extends State<AssignIncentiveScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AssignIncentiveCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text('Promoters Management')),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Assign incentives',
                    style: myFont.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text('Assigning incentive category to promoters'),
                  SizedBox(height: 24),
                  Expanded(
                    child: Column(
                      spacing: 24,
                      children: [
                        MyTextField(placeholder: 'Search Promoter'),
                        Expanded(
                          child: BlocProvider.value(
                            value:
                                sl<PromotersBloc>()..add(FetchPromotersEvent()),
                            child: BlocBuilder<PromotersBloc, PromotersState>(
                              builder: (context, state) {
                                switch (state) {
                                  case PromotersInitial():
                                    return Center(child: Text('Not Fetched'));
                                  case PromotersLoading():
                                    return Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  case PromotersLoaded(:var promoters):
                                    return BlocBuilder<
                                      AssignIncentiveCubit,
                                      AssignIncentiveState
                                    >(
                                      builder: (context, st) {
                                        final selectedUids = st.selectedUids;
                                        promoters.sort((a, b) {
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

                                        return ListView.builder(
                                          itemCount: promoters.length,
                                          itemBuilder: (context, index) {
                                            final promoter = promoters[index];
                                            return Padding(
                                              key: ValueKey(promoter.uid),
                                              padding: const EdgeInsets.only(
                                                bottom: 16.0,
                                              ),
                                              child: BlocBuilder<
                                                AssignIncentiveCubit,
                                                AssignIncentiveState
                                              >(
                                                builder:
                                                    (
                                                      context,
                                                      state,
                                                    ) => PromoterWithCheckbox(
                                                      icon:
                                                          Icons
                                                              .payments_outlined,

                                                      assignedValue:
                                                          promoter
                                                              .incentiveName,
                                                      selected: state
                                                          .selectedUids
                                                          .contains(
                                                            promoter.uid,
                                                          ),
                                                      promoter: promoter,
                                                      onChanged: (value) {
                                                        context
                                                            .read<
                                                              AssignIncentiveCubit
                                                            >()
                                                            .toggle(
                                                              promoter.uid,
                                                            );
                                                      },
                                                    ),
                                              ),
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
                    // blurRadius: 12,
                    // spreadRadius: 2,
                    offset: const Offset(0, -8),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: BlocBuilder<
                          AssignIncentiveCubit,
                          AssignIncentiveState
                        >(
                          builder: (context, state) {
                            return Text(
                              state.selectedUids.length.toString(),
                              style: myFont.copyWith(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Promoters selected',
                        style: myFont.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      TextButton(
                        style: FilledButton.styleFrom(
                          iconSize: 20,
                          textStyle: myFont.copyWith(
                            fontSize: 14,
                            inherit: true,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                        ),
                        onPressed: () {
                          context.read<AssignIncentiveCubit>().clear();
                        },
                        child: Text('Clear'),
                      ),
                      BlocBuilder<AssignIncentiveCubit, AssignIncentiveState>(
                        builder: (context, state) {
                          return FilledButton.icon(
                            style: FilledButton.styleFrom(
                              iconSize: 20,
                              textStyle: myFont.copyWith(
                                fontSize: 14,
                                inherit: true,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                            ),
                            iconAlignment: IconAlignment.end,
                            onPressed:
                                state.selectedUids.isEmpty
                                    ? null
                                    : () => showModalBottomSheet(
                                      isScrollControlled: true,
                                      enableDrag: true,
                                      showDragHandle: true,
                                      context: context,
                                      builder:
                                          (ctx) => BlocProvider.value(
                                            value:
                                                context
                                                    .read<
                                                      AssignIncentiveCubit
                                                    >(),
                                            child: ConfirmAssignmentDialog(),
                                          ),
                                    ),
                            icon: Icon(Icons.arrow_forward),
                            label: Text('Assign'),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
