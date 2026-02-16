import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:isd_application/features/bill_all/bloc/all_bill_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/user_dashboard_bloc.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/category.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/service/bill_service.dart';
import 'package:isd_application/service/category_and_product_service.dart';

part 'bill_entry_event.dart';
part 'bill_entry_state.dart';

class BillEntryBloc extends Bloc<BillEntryEvent, BillEntryState> {
  final _categoryAndProductService = CategoryAndProductService();
  final _billService = BillService();
  final UserDashboardBloc _userDashboardBloc;
  final AllBillBloc _allBillBloc;

  BillEntryBloc(this._userDashboardBloc, this._allBillBloc)
    : super(BillEntryState()) {
    on<FetchProductsFromIncentive>((event, emit) async {
      try {
        emit(BillEntryState(loading: true));

        List<Category> categories = await _categoryAndProductService
            .getCategoriesAndProducts(event.incentiveName);
        emit(
          BillEntryState(categories: categories, loading: false, loaded: true),
        );
      } on FirebaseException catch (e) {
        emit(BillEntryState(loading: false, error: e.message));
      } catch (e) {
        emit(BillEntryState(loading: false, error: e.toString()));
      }
    });
    on<OnDeleteProductFromBillEntryEvent>((event, emit) {
      final products = [...state.soldProducts];

      products.removeAt(event.index);

      emit(state.copyWith(soldProducts: products));
    });
    on<OnInvoicePickEvent>((event, emit) async {
      XFile? invoice;
      if (event.isCamera) {
        final image = await ImagePicker().pickImage(source: ImageSource.camera);
        invoice = image;
      } else {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf', 'jpg', 'webp', 'jpeg'],
        );
        invoice = result!.files.first.xFile;
      }
      if (invoice == null) {
        return;
      } else {
        emit(state.copyWith(invoice: invoice));
      }
    });
    on<AddProductEvent>((event, emit) {
      emit(
        state.copyWith(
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
    on<UploadBillEvent>((event, emit) async {
      var newState = state;
      bool hasError = false;
      if (event.invoiceId.isEmpty) {
        newState = newState.copyWith(inovoiceIdError: 'This field is required');
        hasError = true;
      } else {
        newState = newState.copyWith(inovoiceIdError: null);
        hasError = false;
      }
      if (event.invoice == null) {
        hasError = true;
      }
      if (event.soldDate == null) {
        newState = newState.copyWith(
          soldDateError: 'Select Date',
          inovoiceIdError: newState.inovoiceIdError,
        );
        hasError = true;
      } else {
        hasError = false;
        newState = newState.copyWith(
          soldDateError: null,
          inovoiceIdError: newState.inovoiceIdError,
        );
      }
      if (hasError) {
        emit(newState);
        return;
      } else {
        emit(newState.copyWith(uploading: true));
        try {
          final compressed = await _billService.compressImage(event.invoice!);
          if (compressed == null) {
            emit(state.copyWith(uploadError: 'Compression failed'));
            return;
          }
          String fileName =
              '${DateTime.now().millisecondsSinceEpoch}_${event.invoice!.name}';
          final uploadTask = _billService.uploadInvoice(compressed, fileName);
          await emit.forEach<TaskSnapshot>(
            uploadTask.snapshotEvents,
            onData: (data) {
              double progress = data.bytesTransferred / data.totalBytes;
              return state.copyWith(progress: progress);
            },
            onError:
                (error, stackTrace) =>
                    state.copyWith(uploadError: error.toString()),
          );
          final snapshot = await uploadTask;
          final String downloadUrl = await snapshot.ref.getDownloadURL();

          // Update the Bill object

          Bill bill = Bill(
            invoiceId: event.invoiceId,
            soldProducts: event.soldProducts,
            soldDate: event.soldDate!,
            isPaid: false,
            invoiceUrl: downloadUrl,
            fileName: fileName,
          );

          await _billService.addNewEntry(bill);
          _allBillBloc.add(UpdateNewBill(bill));

          _userDashboardBloc.add(AddNewBillEvent(bill));
          emit(state.copyWith(uploaded: true, uploading: false, loaded: true));
        } on FirebaseException catch (e) {
          emit(state.copyWith(uploadError: e.message));
        } catch (e) {
          emit(state.copyWith(uploadError: e.toString()));
        }
      }
    });

    // on<UpdateProductEvent>((event, emit) {
    //   final updatedList = [...state.soldProducts];
    //   updatedList[event.index] = event.soldProduct;
    //   state.copyWith(soldProducts: updatedList);
    //   // emit(state.copyWith(soldProducts: updatedList));
    // });
    on<ResetBillEvent>((event, emit) {
      emit(
        BillEntryState(
          categories: state.categories,
          loaded: true,
          loading: false,
        ),
      );
    });
  }
}
