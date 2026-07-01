import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/add_incentive_cubit.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class NewIncentiveDialog extends StatefulWidget {
  const NewIncentiveDialog({super.key});

  @override
  State<NewIncentiveDialog> createState() => _NewIncentiveDialogState();
}

class _NewIncentiveDialogState extends State<NewIncentiveDialog> {
  final TextEditingController _incentiveNameController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: BlocProvider(
        create: (context) => sl<AddIncentiveCubit>(),

        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Incentive',
              style: myFont.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            MyTextField(
              placeholder: 'Incentive Name',
              controller: _incentiveNameController,
            ),
            BlocConsumer<AddIncentiveCubit, AddIncentiveState>(
              listener: (context, state) {
                if (state is AddIncentiveSucess) {
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                return Align(
                  alignment: AlignmentGeometry.bottomRight,
                  child:
                      state is AddIncentiveProcessing
                          ? CircularProgressIndicator()
                          : FilledButton(
                            onPressed:
                                () => context
                                    .read<AddIncentiveCubit>()
                                    .onAddIncentive(
                                      Incentive(
                                        name:
                                            _incentiveNameController.text
                                                .trim(),
                                        id: '',
                                      ),
                                      // context.read<IncentiveBloc>(),
                                    ),
                            child: Text('Add'),
                          ),
                );
              },
            ),
            BlocBuilder<AddIncentiveCubit, AddIncentiveState>(
              builder: (context, state) {
                if (state is AddIncentiveError) {
                  return Text(
                    state.error!,
                    style: myFont.copyWith(color: Colors.red),
                  );
                }
                return SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
