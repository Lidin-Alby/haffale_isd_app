import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/bloc/assign_incentive_cubit.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_container.dart';

class PromoterWithCheckbox extends StatelessWidget {
  const PromoterWithCheckbox({super.key, required this.promoter});
  final MyUser promoter;

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  promoter.fullName,
                  style: myFont.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  spacing: 6,
                  children: [
                    Expanded(
                      child: Row(
                        spacing: 2,

                        children: [
                          Icon(
                            Icons.place_outlined,
                            size: 14,
                            color: Color(0xff434654),
                          ),
                          Text(
                            '${promoter.city}, ${promoter.district}',
                            style: myFont.copyWith(
                              color: Color(0xff434654),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        spacing: 2,

                        children: [
                          Icon(
                            Icons.person_outline,
                            size: 14,
                            color: Color(0xff434654),
                          ),
                          Text(
                            'Unassigned',
                            style: myFont.copyWith(
                              color: Color(0xff434654),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          BlocBuilder<AssignIncentiveCubit, AssignIncentiveState>(
            builder: (context, state) {
              final isSelected = state.selectedUids.contains(promoter.uid);
              return Checkbox(
                value: isSelected,
                onChanged: (value) {
                  context.read<AssignIncentiveCubit>().toggle(promoter.uid);
                  // if (!isSelected) {
                  //   context.read<PromotersBloc>().add(SortListEvent(promoter));
                  // }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
