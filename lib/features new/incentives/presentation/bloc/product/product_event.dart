part of 'product_bloc.dart';

sealed class ProductEvent {}

class FetchProductsEvent extends ProductEvent {
  final String incentiveId;
  final String categoryId;

  FetchProductsEvent({required this.categoryId, required this.incentiveId});
}

class AppendProductEvent extends ProductEvent {
  final String categoryId;
  final Product product;

  AppendProductEvent(this.product, this.categoryId);
}

class UpdateProductEvent extends ProductEvent {
  final String incentiveId;
  final String categoryId;
  final Product product;

  UpdateProductEvent({
    required this.incentiveId,
    required this.categoryId,
    required this.product,
  });
}
