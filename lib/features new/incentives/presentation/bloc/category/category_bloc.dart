import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_categories.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetCategories getCategories;
  CategoryBloc(this.getCategories) : super(CategoryInitial()) {
    on<FetchCategoryEvent>(_onFetchCategoriesEvent);
  }
  Future<void> _onFetchCategoriesEvent(
    FetchCategoryEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    final results = await getCategories(event.incentiveId);
    switch (results) {
      case Success<List<Category>>(:final data):
        emit(CategoryLoaded(data));
      case Error<List<Category>>(:final failure):
        emit(CategoryError(failure.message));
    }
  }
}
