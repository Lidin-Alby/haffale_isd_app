part of 'add_product_cubit.dart';

sealed class AddProductState {}

class AddProductInitial extends AddProductState {}

class AddProductProcessing extends AddProductState {}

class AddProductSuccess extends AddProductState {
  final Product product;

  AddProductSuccess({required this.product});
}

class AddProductError extends AddProductState {
  final String? error;

  AddProductError(this.error);
}
