class Category {
  final String id;
  final String name;
  final int productCount;

  Category({this.productCount = 0, required this.name, required this.id});
  Category copyWith({String? name, String? id, int? productCount}) {
    return Category(
      name: name ?? this.name,
      id: id ?? this.id,
      productCount: productCount ?? this.productCount,
    );
  }
}
