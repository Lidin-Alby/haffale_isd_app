import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/models/incentive.dart';

class NewIncentiveSheet extends StatefulWidget {
  const NewIncentiveSheet({super.key, this.oldIncentiveTitle});
  final String? oldIncentiveTitle;

  @override
  State<NewIncentiveSheet> createState() => _NewIncentiveSheetState();
}

class _NewIncentiveSheetState extends State<NewIncentiveSheet> {
  TextEditingController incentiveTitle = TextEditingController();
  TextEditingController incentiveDescription = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: BlocConsumer<IncentiveBloc, IncentiveState>(
        listener: (context, state) {
          if (state.saved) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 16,
                children: [
                  SizedBox(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.oldIncentiveTitle != null
                          ? 'New Copy'
                          : 'Add Incentive',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextFormField(
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value!.trim().isEmpty) {
                        return 'This field is required';
                      }
                      return null;
                    },
                    controller: incentiveTitle,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      isDense: true,
                      label: Text('Incentive Title'),
                    ),
                  ),

                  TextFormField(
                    textCapitalization: TextCapitalization.sentences,

                    controller: incentiveDescription,

                    minLines: 3,
                    maxLines: null,
                    decoration: InputDecoration(
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                      isDense: true,
                      label: Text('Description (Optional)'),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('Cancel'),
                      ),

                      state.saving
                          ? CircularProgressIndicator()
                          : FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<IncentiveBloc>().add(
                                  NewIncentiveEvent(
                                    Incentive(
                                      incentiveTitle:
                                          incentiveTitle.text.trim(),
                                      description:
                                          incentiveDescription.text.trim(),
                                    ),
                                    widget.oldIncentiveTitle,
                                  ),
                                );
                              }
                            },
                            // => widget.incentiveViewModel.addIncentive(
                            //   Incentive(
                            //     incentiveTitle: incentiveTitle.text.trim(),
                            //     products: productControllers.map(
                            //       (key, value) => MapEntry(
                            //         key.text.trim(),
                            //         ProductDetails(
                            //           incentiveAmt: double.parse(
                            //             value['incentiveAmt']!.text.trim(),
                            //           ),
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            child: Text('Save'),
                          ),
                    ],
                  ),
                  if (state.saveError != null)
                    Text(
                      state.saveError.toString(),
                      style: TextStyle(color: Colors.red),
                    ),
                  SizedBox(height: 28),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
