import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/viewModel/incentive_view_model.dart';

class AddIncentiveDialog extends StatefulWidget {
  const AddIncentiveDialog({super.key, required this.oldIncentiveTitle});
  final String? oldIncentiveTitle;

  @override
  State<AddIncentiveDialog> createState() => _AddIncentiveDialogState();
}

class _AddIncentiveDialogState extends State<AddIncentiveDialog> {
  final IncentiveViewModel _incentiveViewModel = IncentiveViewModel();
  TextEditingController incentiveTitle = TextEditingController();
  TextEditingController incentiveDescription = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: ValueListenableBuilder(
        valueListenable: _incentiveViewModel.incentiveSaveListenable,
        builder: (context, state, child) {
          if (state.status == IncentiveSaveStatus.success) {
            _incentiveViewModel.incentiveSaveListenable.value =
                IncentiveSaveState.initial();

            Navigator.of(context).pop(true);
          }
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

                      state.status == IncentiveSaveStatus.saving
                          ? CircularProgressIndicator()
                          : FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _incentiveViewModel.addIncentive(
                                  Incentive(
                                    incentiveTitle: incentiveTitle.text.trim(),
                                    description:
                                        incentiveDescription.text.trim(),
                                  ),
                                  widget.oldIncentiveTitle,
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
                  if (state.status == IncentiveSaveStatus.error)
                    Text(
                      state.error.toString(),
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
