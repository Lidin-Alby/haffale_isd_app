part of 'category_and_products_bloc.dart';

abstract class CategoryAndProductsEvent {}

class FetchCategoryAndProductsEvent extends CategoryAndProductsEvent {
  final String incentiveName;

  FetchCategoryAndProductsEvent(this.incentiveName);
}

class OnEditingEvent extends CategoryAndProductsEvent {
  final int? index;

  OnEditingEvent(this.index);
}

class OnSaveCategoryAndProducts extends CategoryAndProductsEvent {
  final String incentiveTitle;
  final Category category;

  OnSaveCategoryAndProducts(this.category, this.incentiveTitle);
}

class UpdateProductEvent extends CategoryAndProductsEvent {
  final int index;
  final Product product;

  UpdateProductEvent(this.index, this.product);
}

class UpdateCategoryEvent extends CategoryAndProductsEvent {
  final List<Category> categories;

  UpdateCategoryEvent(this.categories);
}

class AddProductEvent extends CategoryAndProductsEvent {}

class OnDeleteProductFromEditEvent extends CategoryAndProductsEvent {
  final int index;

  OnDeleteProductFromEditEvent(this.index);
}

class OnDeleteCategory extends CategoryAndProductsEvent {
  final String incentiveTitle;

  OnDeleteCategory(this.incentiveTitle);
}

class OnResetEvent extends CategoryAndProductsEvent {}
