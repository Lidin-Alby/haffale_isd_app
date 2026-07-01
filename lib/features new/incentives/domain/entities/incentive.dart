class Incentive {
  final String id;
  final String name;
  final int categoryCount;

  Incentive({this.categoryCount = 0, required this.name, required this.id});

  Incentive copWith({String? name, String? id, int? categoryCount}) {
    return Incentive(
      name: name ?? this.name,
      id: id ?? this.id,
      categoryCount: categoryCount ?? this.categoryCount,
    );
  }
}
