part of 'product_bloc.dart';

sealed class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;

  ProductLoaded(this.products);
}

class ProductLoadError extends ProductState {
  final String? error;

  ProductLoadError(this.error);
}
