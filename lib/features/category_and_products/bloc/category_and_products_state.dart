part of 'category_and_products_bloc.dart';

class CategoryAndProductsState {
  final List<Category> categories;
  final bool loading;
  final bool loaded;
  final String? error;
  final bool saving;
  final bool saved;
  final String? saveError;
  final int? editingIndex;
  final bool deleting;
  final bool deleted;
  final String? deleteError;

  CategoryAndProductsState({
    required this.categories,
    this.loading = false,
    this.loaded = false,
    this.error,
    this.saving = false,
    this.saved = false,
    this.saveError,
    this.editingIndex,
    this.deleting = false,
    this.deleted = false,
    this.deleteError,
  });

  CategoryAndProductsState copyWith({
    List<Category>? categories,
    bool? loading,
    bool? loaded,
    String? error,
    bool? saving,
    bool? saved,
    String? saveError,
    int? editingIndex,
    bool? deleting,
    bool? deleted,
    String? deleteError,
  }) {
    return CategoryAndProductsState(
      categories: categories ?? this.categories,
      editingIndex: editingIndex,
      error: error,
      loaded: loaded ?? this.loaded,
      loading: loading ?? this.loading,
      saveError: saveError,
      saved: saved ?? this.saved,
      saving: saving ?? this.saving,
      deleted: deleted ?? this.deleted,
      deleting: deleting ?? this.deleting,
      deleteError: deleteError,
    );
  }
}
