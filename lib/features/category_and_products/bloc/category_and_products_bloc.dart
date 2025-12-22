import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/models/category.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/service/category_and_product_service.dart';

part 'category_and_products_event.dart';
part 'category_and_products_state.dart';

class CategoryAndProductsBloc
    extends Bloc<CategoryAndProductsEvent, CategoryAndProductsState> {
  final _categoryAndProductService = CategoryAndProductService();

  CategoryAndProductsBloc() : super(CategoryAndProductsState(categories: [])) {
    on<FetchCategoryAndProductsEvent>((event, emit) async {
      emit(CategoryAndProductsState(categories: [], loading: true));
      try {
        List<Category> categories = await _categoryAndProductService
            .getCategoriesAndProducts(event.incentiveName);
        emit(
          state.copyWith(categories: categories, loading: false, loaded: true),
        );
      } on FirebaseException catch (e) {
        emit(state.copyWith(loading: false, error: e.message));
      } catch (e) {
        emit(state.copyWith(loading: false, error: e.toString()));
      }
    });

    on<AddProductEvent>((event, emit) {
      final categories = [...state.categories];

      categories[state.editingIndex!].products.add(
        Product(productName: '', incentiveAmt: 0, comboAmt: 0, agingAmt: 0),
      );

      emit(
        state.copyWith(
          categories: state.categories,
          editingIndex: state.editingIndex,
        ),
      );
    });

    on<UpdateProductEvent>((event, emit) {
      final categories = [...state.categories];

      categories[state.editingIndex!].products[event.index] = event.product;

      emit(
        state.copyWith(
          categories: categories,
          editingIndex: state.editingIndex,
        ),
      );
    });
    on<UpdateCategoryEvent>((event, emit) {
      final categories = [...state.categories, ...event.categories];

      emit(state.copyWith(categories: categories));
    });
    on<OnSaveCategoryAndProducts>((event, emit) async {
      emit(state.copyWith(saving: true, editingIndex: state.editingIndex));
      final categories = [...state.categories];
      try {
        await _categoryAndProductService.saveCategory(event.incentiveTitle, [
          event.category,
        ]);
      } on FirebaseException catch (e) {
        emit(
          state.copyWith(
            editingIndex: state.editingIndex,
            saveError: e.message,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            editingIndex: state.editingIndex,
            saveError: e.toString(),
          ),
        );
      }

      categories[state.editingIndex!] = event.category;

      emit(state.copyWith(categories: categories, saved: true, saving: false));
    });

    on<OnDeleteProductFromEditEvent>((event, emit) {
      final categories = [...state.categories];

      categories[state.editingIndex!].products.removeAt(event.index);

      emit(
        state.copyWith(
          categories: state.categories,
          editingIndex: state.editingIndex,
        ),
      );
    });
    on<OnDeleteCategory>((event, emit) async {
      emit(state.copyWith(editingIndex: state.editingIndex, deleting: true));
      final categories = [...state.categories];
      try {
        await _categoryAndProductService.deleteCategory(
          event.incentiveTitle,
          state.categories[state.editingIndex!].categoryName,
        );
        categories.removeAt(state.editingIndex!);
        emit(
          state.copyWith(
            categories: categories,
            deleting: false,
            deleted: true,
          ),
        );
      } on FirebaseException catch (e) {
        emit(state.copyWith(deleting: false, deleteError: e.message));
      } catch (e) {
        emit(state.copyWith(deleting: false, deleteError: e.toString()));
      }
    });

    on<OnResetEvent>((event, emit) {
      emit(
        CategoryAndProductsState(categories: state.categories, loaded: true),
      );
    });

    on<OnEditingEvent>((event, emit) {
      emit(state.copyWith(editingIndex: event.index));
    });
  }
}
