part of 'new_category_bloc.dart';

class NewCategoryState {
  final int selectedIndex;
  final List<Product> products;
  final bool saving;
  final bool saved;
  final String? error;
  final PlatformFile? csvFile;

  NewCategoryState({
    this.selectedIndex = 0,
    required this.products,
    this.saving = false,
    this.saved = false,
    this.error,
    this.csvFile,
  });

  NewCategoryState copyWith({
    int? selectedIndex,
    List<Product>? products,
    bool? saving,
    bool? saved,
    PlatformFile? csvFile,
    String? error,
  }) {
    return NewCategoryState(
      products: products ?? this.products,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      saved: saved ?? this.saved,
      saving: saving ?? this.saving,
      csvFile: csvFile,
      error: error,
    );
  }
}
