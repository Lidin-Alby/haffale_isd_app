part of 'bill_entry_bloc.dart';

class BillEntryState {
  final bool loading;
  final List<Category> categories;
  final bool loaded;
  final String? error;
  final String? inovoiceIdError;
  final String? soldDateError;
  final List<SoldProduct> soldProducts;
  final bool fileError;
  final XFile? invoice;
  final bool uploading;
  final double? progress;
  final bool uploaded;
  final String? uploadError;

  BillEntryState({
    this.loading = false,
    this.categories = const [],
    this.soldProducts = const [],
    this.loaded = false,
    this.error,
    this.inovoiceIdError,
    this.soldDateError,
    this.fileError = false,
    this.invoice,
    this.uploading = false,
    this.progress,
    this.uploaded = false,
    this.uploadError,
  });

  BillEntryState copyWith({
    bool? loading,
    List<Category>? categories,
    bool? loaded,
    String? error,
    String? inovoiceIdError,
    String? soldDateError,
    List<SoldProduct>? soldProducts,
    bool? fileError,
    XFile? invoice,
    bool? uploading,
    double? progress,
    bool? uploaded,
    String? uploadError,
  }) {
    return BillEntryState(
      categories: categories ?? this.categories,
      error: error ?? this.error,
      soldProducts: soldProducts ?? this.soldProducts,
      fileError: fileError ?? this.fileError,
      inovoiceIdError: inovoiceIdError,
      invoice: invoice ?? this.invoice,
      loaded: loaded ?? this.loaded,
      loading: loading ?? this.loading,
      progress: progress ?? this.progress,
      soldDateError: soldDateError,
      uploadError: uploadError ?? this.uploadError,
      uploaded: uploaded ?? this.uploaded,
      uploading: uploading ?? this.uploading,
    );
  }
}
