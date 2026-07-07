import 'package:csv/csv.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/category.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/product.dart';

class ParsedCategory {
  final Category category;
  final List<Product> products;

  ParsedCategory(this.category, this.products);
}

class ParseCategoriesFromCsv {
  List<ParsedCategory> call(String rawData) {
    final rows = CsvToListConverter().convert(rawData);
    final dataRows = rows.sublist(1);
    final Map<String, List<Product>> grouped = {};
    for (var row in dataRows) {
      final categoryName = row[0].toString();
      final product = Product(
        name: row[1].toString(),
        defaultAmt: double.tryParse(row[2].toString()) ?? 0,
        comboAmt: double.tryParse(row[2].toString()) ?? 0,
        agingAmt: double.tryParse(row[2].toString()) ?? 0,
        id: '',
      );
      grouped.putIfAbsent(categoryName, () => []).add(product);
    }
    return grouped.entries
        .map(
          (e) => ParsedCategory(
            Category(name: e.key, id: '', productCount: e.value.length),
            e.value,
          ),
        )
        .toList();
  }
}
