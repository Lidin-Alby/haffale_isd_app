part of 'product_bloc.dart';

sealed class ProductEvent {}

class FetchProductsEvent extends ProductEvent {
  final String categoryId;

  FetchProductsEvent(this.categoryId);
}
