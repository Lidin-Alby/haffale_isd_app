import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_product.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/edit_product.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/product_bloc.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  final AddProduct _addProduct;
  final EditProduct _editProduct;
  final ProductBloc _productBloc;
  AddProductCubit(this._addProduct, this._productBloc, this._editProduct)
    : super(AddProductInitial());
  void onAddProduct(
    String incentiveId,
    String categoryId,
    Product product,
  ) async {
    emit(AddProductProcessing());
    final results = await _addProduct(incentiveId, categoryId, product);
    switch (results) {
      case Success<Product>(:var data):
        emit(AddProductSuccess(product: data));
        _productBloc.add(AppendProductEvent(data, categoryId));
      case Error<Product>(:var failure):
        emit(AddProductError(failure.message));
    }
  }

  void onEditProduct(
    String incentiveId,
    String categoryId,
    Product product,
  ) async {
    emit(AddProductProcessing());
    final results = await _editProduct(incentiveId, categoryId, product);
    switch (results) {
      case Success<Product>(:var data):
        emit(AddProductSuccess(product: data));
        _productBloc.add(
          UpdateProductEvent(
            categoryId: categoryId,
            incentiveId: incentiveId,
            product: product,
          ),
        );
      case Error<Product>(:var failure):
        emit(AddProductError(failure.message));
    }
  }
}
