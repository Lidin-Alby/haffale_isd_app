import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/bill_entry/bloc/bill_entry_bloc.dart';
import 'package:isd_application/features/bill_entry/bloc/item_bloc.dart';
import 'package:isd_application/features/bill_entry/presentation/widgets/item.dart';

import 'package:isd_application/models/user.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

class NewBillEntry extends StatefulWidget {
  const NewBillEntry({super.key, required this.myUser});
  final MyUser myUser;

  @override
  State<NewBillEntry> createState() => _NewBillEntryState();
}

class _NewBillEntryState extends State<NewBillEntry> {
  final _formKey = GlobalKey<FormState>();
  DateTime? soldDate;

  TextEditingController dateController = TextEditingController();
  TextEditingController invoiceId = TextEditingController();

  @override
  void initState() {
    context.read<BillEntryBloc>().add(
      FetchProductsFromIncentive(widget.myUser.incentiveName!),
    );
    super.initState();
  }

  // @override
  // void dispose() {
  //   context.read<BillEntryBloc>().add(ResetBillEvent());
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    final billEntryBloc = context.read<BillEntryBloc>();

    return Scaffold(
      appBar: AppBar(title: Text('New Entry'), forceMaterialTransparency: true),
      body: BlocConsumer<BillEntryBloc, BillEntryState>(
        listener: (context, state) {
          if (state.uploaded) {
            invoiceId.clear();
            dateController.clear();
            soldDate = null;
            ScaffoldMessenger.of(context).showSnackBar(
              mySnackBar(context, message: 'Upload Successful', isError: false),
            );
            billEntryBloc.add(ResetBillEvent());
          }
          if (!state.uploaded && state.uploadError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              mySnackBar(context, message: state.uploadError!, isError: true),
            );
          }
        },
        builder: (context, state) {
          if (state.error != null) {
            return Center(child: Text(state.error!));
          }
          if (state.loaded) {
            return BlocProvider(
              create: (context) => ItemBloc(),
              child: BlocBuilder<BillEntryBloc, BillEntryState>(
                builder: (context, state) {
                  return SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.all(30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            TextFormField(
                              controller: invoiceId,
                              decoration: InputDecoration(
                                labelText: 'Invoice ID',
                                errorText: state.inovoiceIdError,
                              ),
                            ),
                            SizedBox(height: 16),
                            Text('Products'),
                            SizedBox(height: 8),
                            Column(
                              children: [
                                for (
                                  int i = 0;
                                  i < state.soldProducts.length;
                                  i++
                                )
                                  Item(
                                    key: ValueKey(state.soldProducts[i]),

                                    index: i,
                                    categories: state.categories,
                                  ),
                              ],
                            ),
                            IconButton(
                              onPressed: () {
                                context.read<BillEntryBloc>().add(
                                  AddProductEvent(),
                                );
                                context.read<ItemBloc>().add(OnAdd());
                              },
                              icon: Icon((Icons.add_rounded)),
                            ),
                            SizedBox(height: 20),

                            TextFormField(
                              controller: dateController,
                              readOnly: true,
                              decoration: InputDecoration(
                                isDense: true,
                                label: Text('Date'),
                                errorText: state.soldDateError,
                              ),
                              onTap: () async {
                                DateTime? date = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2022),
                                  lastDate: DateTime.now(),
                                );
                                if (date != null) {
                                  dateController.text = DateFormat(
                                    'dd-MM-yyyy',
                                  ).format(date);
                                }
                                soldDate = date!;
                              },
                            ),
                            SizedBox(height: 20),
                            Text('Invoice:'),

                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(),
                                    ),
                                    child: Text(
                                      state.invoice == null
                                          ? 'No file selected'
                                          : state.invoice!.name,
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ),
                                IconButton.filled(
                                  onPressed: () {
                                    billEntryBloc.add(
                                      OnInvoicePickEvent(false),
                                    );
                                  },
                                  icon: Icon(Icons.attach_file_rounded),
                                ),
                                IconButton.filled(
                                  onPressed: () {
                                    billEntryBloc.add(OnInvoicePickEvent(true));
                                  },
                                  icon: Icon(Icons.camera_alt_outlined),
                                ),
                              ],
                            ),
                            if (state.fileError)
                              Text(
                                'This field is required',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                  fontSize: 12,
                                ),
                              ),
                            SizedBox(height: 82),
                            Align(
                              alignment: Alignment.centerRight,
                              child:
                                  state.uploading
                                      ? Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (state.progress != null &&
                                              (state.progress != 0 &&
                                                  state.progress != 100))
                                            Text('${(state.progress!) * 100}'),
                                          CircularProgressIndicator(),
                                        ],
                                      )
                                      : FilledButton(
                                        onPressed: () {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            context.read<BillEntryBloc>().add(
                                              UploadBillEvent(
                                                invoiceId:
                                                    invoiceId.text.trim(),
                                                soldDate: soldDate,
                                                invoice: state.invoice,
                                                soldProducts:
                                                    context
                                                        .read<ItemBloc>()
                                                        .state
                                                        .soldProducts,
                                              ),
                                            );
                                          }
                                        },
                                        child: Text('Upload'),
                                      ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
