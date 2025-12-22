import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/models/category.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/widgets/item_widget.dart';

part 'item_event.dart';
part 'item_state.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  ItemBloc() : super(ItemState(soldProducts: [])) {
    on<OnCategorySelected>((event, emit) {
      emit(state.copyWith(selectedCategory: event.categoryName));
    });
    on<OnIncentiveTypeSelected>((event, emit) {
      emit(state.copyWith(incentiveType: event.incentiveType));
    });
    on<Reset>((event, emit) {
      emit(ItemState(soldProducts: []));
    });

    on<OnAdd>((event, emit) {
      emit(
        ItemState(
          soldProducts: [
            ...state.soldProducts,
            SoldProduct(
              productName: '',
              incentiveAmt: 0,
              categoryName: '',
              qty: 0,
              value: 0,
            ),
          ],
        ),
      );
    });
    on<OnUpdateItem>((event, emit) {
      final updatedList = [...state.soldProducts];
      updatedList[event.index] = event.soldProduct;
      emit(state.copyWith(soldProducts: updatedList));
    });
    on<OnDelete>((event, emit) {
      final updatedList = [...state.soldProducts];
      updatedList.removeAt(event.index);
      emit(state.copyWith(soldProducts: updatedList));
    });
  }
}
