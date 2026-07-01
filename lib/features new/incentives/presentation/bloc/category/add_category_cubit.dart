import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_category.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/category_bloc.dart';

part 'add_category_state.dart';

class AddCategoryCubit extends Cubit<AddCategoryState> {
  final AddCategory _addCategory;
  final CategoryBloc _categoryBloc;
  AddCategoryCubit(this._addCategory, this._categoryBloc)
    : super(AddCategoryInitial());

  void onAddCategory(String incentiveId, Category category) async {
    emit(AddCategoryProcessing());
    final results = await _addCategory(incentiveId, category);
    switch (results) {
      case Success<Category>(:var data):
        emit(AddCategorySuccess(data));
        _categoryBloc.add(
          AppendCategoryEvent(category: data, incentiveId: incentiveId),
        );
      case Error<Category>(:var failure):
        emit(AddCategoryError(failure.message));
    }
  }
}
