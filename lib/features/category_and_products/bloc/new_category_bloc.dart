import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/models/category.dart';
import 'package:isd_application/models/product.dart';
import 'package:isd_application/service/category_and_product_service.dart';

part 'new_category_state.dart';
part 'new_category_event.dart';

class NewCategoryBloc extends Bloc<NewCategoryEvent, NewCategoryState> {
  final _categoryAndProductService = CategoryAndProductService();
  final CategoryAndProductsBloc _categoryAndProductsBloc;
  NewCategoryBloc(this._categoryAndProductsBloc)
    : super(NewCategoryState(products: [])) {
    on<AddNewProductEvent>((event, emit) {
      emit(
        state.copyWith(
          products: [
            ...state.products,
            Product(productName: '', incentiveAmt: 0, comboAmt: 0, agingAmt: 0),
          ],
        ),
      );
    });
    on<OnToggeleUploadEvent>((event, emit) {
      emit(state.copyWith(selectedIndex: event.index));
    });

    on<DeleteProductFromNewCategory>((event, emit) {
      final updatedProducts = [...state.products];

      updatedProducts.removeAt(event.index);

      emit(state.copyWith(products: updatedProducts));
    });

    on<UpdateProductInNewCategoryEvent>((event, emit) {
      final updatedProducts = [...state.products];
      updatedProducts[event.index] = event.product;
      emit(state.copyWith(products: updatedProducts));
    });

    on<OnSaveNewCategoryEvent>((event, emit) async {
      emit(state.copyWith(saving: true));
      final category = event.category;
      try {
        await _categoryAndProductService.saveCategory(event.incentiveTitle, [
          event.category,
        ]);
        _categoryAndProductsBloc.add(UpdateCategoryEvent([category]));
        emit(NewCategoryState(products: [], saved: true, saving: false));
      } on FirebaseException catch (e) {
        emit(state.copyWith(error: e.message, saving: false));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), saving: false));
      }
    });

    on<OnCSVFilePickEvent>((event, emit) async {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );
      if (result != null) {
        emit(state.copyWith(csvFile: result.files.single));
      }
    });
    on<OnUploadEvent>((event, emit) async {
      emit(state.copyWith(saving: true, csvFile: state.csvFile));

      try {
        List<Category> categories = await _categoryAndProductService.addWithCSV(
          state.csvFile!,
          event.incentiveTitle,
        );
        _categoryAndProductsBloc.add(UpdateCategoryEvent(categories));
        emit(NewCategoryState(products: [], saved: true));
      } on FirebaseException catch (e) {
        emit(state.copyWith(error: e.message, saving: false));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), saving: false));
      }
    });

    on<ResetNewCategory>((event, emit) {
      emit(NewCategoryState(products: []));
    });
  }
}
