import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/add_category_cubit.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class NewCategoryDialog extends StatefulWidget {
  const NewCategoryDialog({super.key, required this.incentiveId});
  final String incentiveId;

  @override
  State<NewCategoryDialog> createState() => _NewCategoryDialogState();
}

class _NewCategoryDialogState extends State<NewCategoryDialog> {
  final TextEditingController _categoryNameController = TextEditingController();
  ValueNotifier<bool> isCSVNotifier = ValueNotifier(false);
  ValueNotifier<PlatformFile?> csvNotifier = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: BlocProvider(
        create: (context) => sl<AddCategoryCubit>(),

        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Category',
              style: myFont.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            ValueListenableBuilder(
              valueListenable: isCSVNotifier,
              builder: (context, value, child) {
                return Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          isCSVNotifier.value = false;
                        },
                        child: Container(
                          padding: EdgeInsets.only(bottom: 2),
                          alignment: Alignment.center,

                          decoration: BoxDecoration(
                            border:
                                !value
                                    ? Border(bottom: BorderSide(width: 3))
                                    : null,
                          ),
                          child: Text(
                            'Manual',
                            style: myFont.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          isCSVNotifier.value = true;
                        },
                        child: Container(
                          padding: EdgeInsets.only(bottom: 2),

                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border:
                                value
                                    ? Border(bottom: BorderSide(width: 3))
                                    : null,
                          ),
                          child: Text(
                            'CSV',
                            style: myFont.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(),

            ValueListenableBuilder(
              valueListenable: isCSVNotifier,
              builder: (context, value, child) {
                return !value
                    ? MyTextField(
                      placeholder: 'Category Name',
                      controller: _categoryNameController,
                    )
                    : Center(
                      child: ValueListenableBuilder(
                        valueListenable: csvNotifier,
                        builder: (context, csvFile, child) {
                          return Column(
                            spacing: 20,
                            children: [
                              TextButton.icon(
                                onPressed: () async {
                                  final file = await FilePicker.platform
                                      .pickFiles(
                                        type: FileType.custom,
                                        allowedExtensions: ['csv'],
                                      );
                                  if (file != null) {
                                    csvNotifier.value = file.files.single;
                                  }
                                },
                                label: Text('Pick CSV file'),
                                icon: Icon(Icons.file_upload_outlined),
                              ),
                              Text(
                                csvFile != null
                                    ? csvFile.name
                                    : 'No file selected',
                              ),
                            ],
                          );
                        },
                      ),
                    );
              },
            ),
            BlocConsumer<AddCategoryCubit, AddCategoryState>(
              listener: (context, state) {
                if (state is AddCategorySuccess) {
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                return Column(
                  children: [
                    Align(
                      alignment: AlignmentGeometry.bottomRight,
                      child:
                          state is AddCategoryProcessing
                              ? CircularProgressIndicator()
                              : FilledButton(
                                onPressed: () async {
                                  if (isCSVNotifier.value) {
                                    final String rawData;
                                    if (!kIsWeb) {
                                      final file = File(
                                        csvNotifier.value!.path!,
                                      );
                                      final rawBytes = await file.readAsBytes();
                                      rawData = String.fromCharCodes(rawBytes);
                                    } else {
                                      final rawBytes = csvNotifier.value!.bytes;
                                      rawData = String.fromCharCodes(rawBytes!);
                                    }
                                    context
                                        .read<AddCategoryCubit>()
                                        .onAddCategoryCsv(
                                          widget.incentiveId,
                                          rawData,
                                        );
                                  } else {
                                    context
                                        .read<AddCategoryCubit>()
                                        .onAddCategory(
                                          widget.incentiveId,
                                          Category(
                                            name:
                                                _categoryNameController.text
                                                    .trim(),
                                            id: '',
                                          ),
                                        );
                                  }
                                },
                                child: Text('Add'),
                              ),
                    ),
                    if (state is AddCategoryError)
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: Text(
                          state.error!,
                          style: myFont.copyWith(color: Colors.red),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
