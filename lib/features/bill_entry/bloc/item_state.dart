part of 'item_bloc.dart';

class ItemState {
  final Category? selectedCategory;
  final Product? product;
  final IncentiveType? incentiveType;
  final List<SoldProduct> soldProducts;

  ItemState({
    this.incentiveType,
    this.selectedCategory,
    this.product,
    required this.soldProducts,
  });

  ItemState copyWith({
    Category? selectedCategory,
    Product? product,
    IncentiveType? incentiveType,
    List<SoldProduct>? soldProducts,
  }) {
    return ItemState(
      incentiveType: incentiveType ?? this.incentiveType,
      product: product ?? this.product,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      soldProducts: soldProducts ?? this.soldProducts,
    );
  }
}
