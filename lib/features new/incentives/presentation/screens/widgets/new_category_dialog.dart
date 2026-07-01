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

            MyTextField(
              placeholder: 'Category Name',
              controller: _categoryNameController,
            ),
            BlocConsumer<AddCategoryCubit, AddCategoryState>(
              listener: (context, state) {
                if (state is AddCategorySuccess) {
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                return Align(
                  alignment: AlignmentGeometry.bottomRight,
                  child:
                      state is AddCategoryProcessing
                          ? CircularProgressIndicator()
                          : FilledButton(
                            onPressed:
                                () => context
                                    .read<AddCategoryCubit>()
                                    .onAddCategory(
                                      widget.incentiveId,
                                      Category(
                                        name:
                                            _categoryNameController.text.trim(),
                                        id: '',
                                      ),
                                    ),
                            child: Text('Add'),
                          ),
                );
              },
            ),
            BlocBuilder<AddCategoryCubit, AddCategoryState>(
              builder: (context, state) {
                if (state is AddCategoryError) {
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
