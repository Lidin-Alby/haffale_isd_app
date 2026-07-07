part of 'add_category_cubit.dart';

sealed class AddCategoryState {}

class AddCategoryInitial extends AddCategoryState {}

class AddCategoryProcessing extends AddCategoryState {}

class AddCategorySuccess extends AddCategoryState {
  final Category? category;

  AddCategorySuccess(this.category);
}

class AddCategoryError extends AddCategoryState {
  final String? error;

  AddCategoryError(this.error);
}
