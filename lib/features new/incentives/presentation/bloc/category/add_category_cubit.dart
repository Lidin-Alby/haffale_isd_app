import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_category.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_category_bundle.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/parse_categories_from_csv.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/category_bloc.dart';

part 'add_category_state.dart';

class AddCategoryCubit extends Cubit<AddCategoryState> {
  final AddCategory _addCategory;
  final CategoryBloc _categoryBloc;
  final ParseCategoriesFromCsv _categoriesFromCsv;
  final AddCategoryBundle _addCategoryBundle;
  AddCategoryCubit(
    this._addCategory,
    this._categoryBloc,
    this._categoriesFromCsv,
    this._addCategoryBundle,
  ) : super(AddCategoryInitial());

  void onAddCategory(String incentiveId, Category category) async {
    emit(AddCategoryProcessing());
    final results = await _addCategory(incentiveId, category);
    switch (results) {
      case Success<Category>(:var data):
        emit(AddCategorySuccess(data));
        _categoryBloc.add(
          AppendCategoryEvent(categories: [data], incentiveId: incentiveId),
        );
      case Error<Category>(:var failure):
        emit(AddCategoryError(failure.message));
    }
  }

  void onAddCategoryCsv(String incentiveId, String rawData) async {
    emit(AddCategoryProcessing());
    final parsed = _categoriesFromCsv(rawData);
    final results = await _addCategoryBundle(parsed, incentiveId);
    switch (results) {
      case Success<void>():
        emit(AddCategorySuccess(null));
        _categoryBloc.add(FetchCategoryEvent(incentiveId: incentiveId));
      case Error<void>(:var failure):
        emit(AddCategoryError(failure.message));
    }
  }
}
