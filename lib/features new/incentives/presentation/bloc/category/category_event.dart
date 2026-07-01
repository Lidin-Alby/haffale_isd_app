part of 'category_bloc.dart';

sealed class CategoryEvent {}

class FetchCategoryEvent extends CategoryEvent {
  final String incentiveId;

  FetchCategoryEvent({required this.incentiveId});
}

class AppendCategoryEvent extends CategoryEvent {
  final String incentiveId;
  final Category category;

  AppendCategoryEvent({required this.category, required this.incentiveId});
}

class UpdateProductCountEvent extends CategoryEvent {
  final String categoryId;

  UpdateProductCountEvent(this.categoryId);
}
