import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/new_category_bloc.dart';
import 'package:isd_application/features/category_and_products/presentation/widgets/product_widget.dart';
import 'package:isd_application/models/category.dart';

class NewCategoryAndProductsSheet extends StatefulWidget {
  const NewCategoryAndProductsSheet({super.key, required this.incentiveTitle});
  final String incentiveTitle;

  @override
  State<NewCategoryAndProductsSheet> createState() =>
      _NewCategoryAndProductsSheetState();
}

class _NewCategoryAndProductsSheetState
    extends State<NewCategoryAndProductsSheet> {
  TextEditingController categoryNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        28,
        20,
        MediaQuery.of(context).viewInsets.bottom,
      ),
      child: BlocConsumer<NewCategoryBloc, NewCategoryState>(
        listener: (context, state) {
          if (state.saved) {
            Navigator.pop(context);
            context.read<NewCategoryBloc>().add(ResetNewCategory());
          }
        },
        builder: (context, state) {
          final newCategoryBloc = context.read<NewCategoryBloc>();

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        newCategoryBloc.add((OnToggeleUploadEvent(0)));
                      },
                      child: Column(
                        children: [
                          Text(
                            'Manual',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (state.selectedIndex == 0) Divider(thickness: 2),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        newCategoryBloc.add((OnToggeleUploadEvent(1)));
                      },
                      child: Column(
                        children: [
                          Text(
                            'File',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (state.selectedIndex == 1) Divider(thickness: 2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              state.selectedIndex == 0
                  ? Flexible(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 16),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Add Category and Product',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(height: 24),
                            TextFormField(
                              textCapitalization: TextCapitalization.words,

                              validator: (value) {
                                if (value!.trim().isEmpty) {
                                  return 'This field is required';
                                }
                                return null;
                              },
                              controller: categoryNameController,
                              decoration: InputDecoration(
                                labelText: 'Category',
                              ),
                            ),
                            SizedBox(height: 12),
                            for (
                              int index = 0;
                              index < state.products.length;
                              index++
                            )
                              ProductWidget(
                                key: ValueKey(state.products[index].uid),
                                index: index,
                                isNewCategory: true,
                                product: state.products[index],
                              ),
                            TextButton(
                              onPressed: () {
                                newCategoryBloc.add(AddNewProductEvent());
                              },
                              child: Icon(Icons.add),
                            ),
                            SizedBox(height: 10),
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
                                          newCategoryBloc.add(
                                            OnSaveNewCategoryEvent(
                                              widget.incentiveTitle,
                                              Category(
                                                categoryName:
                                                    categoryNameController.text
                                                        .trim(),
                                                products: state.products,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      child: Text('Add'),
                                    ),
                              ],
                            ),
                            if (state.error != null)
                              Text(
                                state.error.toString(),
                                style: TextStyle(color: Colors.red),
                              ),
                            SizedBox(height: 60),
                          ],
                        ),
                      ),
                    ),
                  )
                  : Flexible(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 26),
                        ElevatedButton(
                          onPressed: () async {
                            newCategoryBloc.add(OnCSVFilePickEvent());
                          },
                          child: Text('Pick File'),
                        ),
                        SizedBox(height: 8),
                        if (state.csvFile != null) Text(state.csvFile!.name),
                        SizedBox(height: 180),
                        state.saving
                            ? CircularProgressIndicator()
                            : Row(
                              spacing: 8,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancel'),
                                ),
                                FilledButton(
                                  onPressed: () {
                                    newCategoryBloc.add(
                                      OnUploadEvent(widget.incentiveTitle),
                                    );
                                  },
                                  child: Text('Upload'),
                                ),
                              ],
                            ),
                        SizedBox(height: 60),
                      ],
                    ),
                  ),
              if (state.error != null) Text(state.error!),
            ],
          );
        },
      ),
    );
  }
}
