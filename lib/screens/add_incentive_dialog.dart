import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/viewModel/incentive_view_model.dart';
import 'package:isd_application/widgets/product_controller_widget.dart';

class AddIncentiveDialog extends StatefulWidget {
  const AddIncentiveDialog({super.key, required this.incentiveViewModel});
  final IncentiveViewModel incentiveViewModel;

  @override
  State<AddIncentiveDialog> createState() => _AddIncentiveDialogState();
}

class _AddIncentiveDialogState extends State<AddIncentiveDialog> {
  TextEditingController incentiveTitle = TextEditingController();
  Map<TextEditingController, Map<String, TextEditingController>>
  productControllers = {};
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.incentiveViewModel.incentiveSaveListenable,
      builder: (context, state, child) {
        if (state.status == IncentiveSaveStatus.success) {
          Navigator.of(context).pop();
          widget.incentiveViewModel.incentiveSaveListenable.value =
              IncentiveSaveState.initial();
        }
        return AlertDialog(
          title: Text('Add Incentive'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: incentiveTitle,
                decoration: InputDecoration(
                  isDense: true,
                  label: Text('Incentive Title'),
                ),
              ),
              SizedBox(height: 20),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 6,
                    children: [
                      for (var productName in productControllers.keys)
                        ProductControllerWidget(
                          validator: (value) {},
                          productName: productName,
                          productDetails: productControllers[productName]!,

                          onPressed: (product) {
                            setState(() {
                              productControllers.remove(product);
                            });
                          },
                        ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            productControllers.addAll({
                              TextEditingController(): {
                                'incentiveAmt': TextEditingController(),
                              },
                            });
                          });
                        },
                        child: Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
              ),

              if (state.status == IncentiveSaveStatus.error)
                Text(
                  state.error.toString(),
                  style: TextStyle(color: Colors.red),
                ),
            ],
          ),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),

            state.status == IncentiveSaveStatus.saving
                ? CircularProgressIndicator()
                : FilledButton(
                  onPressed:
                      () => widget.incentiveViewModel.addIncentive(
                        Incentive(
                          incentiveTitle: incentiveTitle.text.trim(),
                          products: productControllers.map(
                            (key, value) => MapEntry(
                              key.text.trim(),
                              ProductDetails(
                                incentiveAmt: double.parse(
                                  value['incentiveAmt']!.text.trim(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  child: Text('Save'),
                ),
          ],
        );
      },
    );
  }
}
