import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_categories.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/incentive_bloc.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetCategories _getCategories;
  final IncentiveBloc _incentiveBloc;
  CategoryBloc(this._getCategories, this._incentiveBloc)
    : super(CategoryInitial()) {
    on<FetchCategoryEvent>(_onFetchCategoriesEvent);
    on<AppendCategoryEvent>(_onAppendCategoryEvent);
    on<UpdateProductCountEvent>(_onUpdateProductCountEvent);
  }
  Future<void> _onFetchCategoriesEvent(
    FetchCategoryEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    final results = await _getCategories(event.incentiveId);
    switch (results) {
      case Success<List<Category>>(:final data):
        emit(CategoryLoaded(data));
      case Error<List<Category>>(:final failure):
        emit(CategoryError(failure.message));
    }
  }

  Future<void> _onAppendCategoryEvent(
    AppendCategoryEvent event,
    Emitter<CategoryState> emit,
  ) async {
    final current = state;
    if (current is CategoryLoaded) {
      emit(CategoryLoaded([...current.categories, ...event.categories]));
      _incentiveBloc.add(UpdateCategoryCount(event.incentiveId));
    }
  }

  _onUpdateProductCountEvent(
    UpdateProductCountEvent event,
    Emitter<CategoryState> emit,
  ) {
    final current = state;

    if (current is! CategoryLoaded) return;
    final updated =
        current.categories.map((e) {
          if (e.id == event.categoryId) {
            return e.copyWith(productCount: e.productCount + 1);
          }
          return e;
        }).toList();
    emit(CategoryLoaded([...updated]));
  }
}
