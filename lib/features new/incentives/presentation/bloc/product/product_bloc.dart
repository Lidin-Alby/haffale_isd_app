import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_products.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/category_bloc.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts _getProducts;
  final CategoryBloc _categoryBloc;
  ProductBloc(this._getProducts, this._categoryBloc) : super(ProductInitial()) {
    on<FetchProductsEvent>(_onFetchProductsEvent);
    on<AppendProductEvent>(_onAppendProductEvent);
    on<UpdateProductEvent>(_onUpdateProductEvent);
  }
  _onFetchProductsEvent(
    FetchProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final results = await _getProducts(
      incentiveId: event.incentiveId,
      categoryId: event.categoryId,
    );
    switch (results) {
      case Success<List<Product>>(:var data):
        emit(ProductLoaded(data));
      case Error<List<Product>>(:var failure):
        emit(ProductLoadError(failure.message));
    }
  }

  _onAppendProductEvent(
    AppendProductEvent event,
    Emitter<ProductState> emit,
  ) async {
    final current = state;
    if (current is ProductLoaded) {
      emit(ProductLoaded([...current.products, event.product]));
      _categoryBloc.add(UpdateProductCountEvent(event.categoryId));
    }
  }

  _onUpdateProductEvent(UpdateProductEvent event, Emitter<ProductState> emit) {
    final current = state;
    if (current is! ProductLoaded) return;

    final updated = current.products.map((e) {
      if (e.id == event.product.id) {
        return e.copyWith(
          agingAmt: e.agingAmt,
          comboAmt: e.comboAmt,
          defaultAmt: e.defaultAmt,
          name: e.name,
        );
      }
      return e;
    });

    emit(ProductLoaded([...updated]));
  }
}
