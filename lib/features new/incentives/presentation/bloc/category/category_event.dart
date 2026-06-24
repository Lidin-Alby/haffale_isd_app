part of 'category_bloc.dart';

sealed class CategoryEvent {}

class FetchCategoryEvent extends CategoryEvent {
  final String incentiveId;

  FetchCategoryEvent({required this.incentiveId});
}
