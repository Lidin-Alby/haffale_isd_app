part of 'item_bloc.dart';

abstract class ItemEvent {}

class OnCategorySelected extends ItemEvent {
  final Category categoryName;

  OnCategorySelected(this.categoryName);
}

class OnIncentiveTypeSelected extends ItemEvent {
  final IncentiveType incentiveType;

  OnIncentiveTypeSelected(this.incentiveType);
}

class OnUpdateItem extends ItemEvent {
  final int index;
  final SoldProduct soldProduct;

  OnUpdateItem(this.soldProduct, this.index);
}

class OnAdd extends ItemEvent {}

class OnDelete extends ItemEvent {
  final int index;

  OnDelete(this.index);
}

class Reset extends ItemEvent {}
