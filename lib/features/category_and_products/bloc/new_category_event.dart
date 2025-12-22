part of 'new_category_bloc.dart';

abstract class NewCategoryEvent {}

class OnToggeleUploadEvent extends NewCategoryEvent {
  final int index;

  OnToggeleUploadEvent(this.index);
}

class AddNewProductEvent extends NewCategoryEvent {}

class UpdateProductInNewCategoryEvent extends NewCategoryEvent {
  final int index;
  final Product product;

  UpdateProductInNewCategoryEvent(this.index, this.product);
}

class DeleteProductFromNewCategory extends NewCategoryEvent {
  final int index;

  DeleteProductFromNewCategory(this.index);
}

class OnCSVFilePickEvent extends NewCategoryEvent {}

class OnUploadEvent extends NewCategoryEvent {
  final String incentiveTitle;

  OnUploadEvent(this.incentiveTitle);
}

class OnSaveNewCategoryEvent extends NewCategoryEvent {
  final String incentiveTitle;
  final Category category;

  OnSaveNewCategoryEvent(this.incentiveTitle, this.category);
}

class ResetNewCategory extends NewCategoryEvent {}
