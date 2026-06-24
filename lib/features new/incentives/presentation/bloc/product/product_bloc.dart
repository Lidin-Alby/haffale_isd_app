import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInitial()) {
    on<FetchProductsEvent>(_onFetchProductsEvent);
  }
  _onFetchProductsEvent(
    FetchProductsEvent event,
    Emitter<ProductState> emit,
  ) async {}
}
