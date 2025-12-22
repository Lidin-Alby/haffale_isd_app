import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:isd_application/models/category.dart';
import 'package:flutter/foundation.dart' as web;

class CategoryAndProductService {
  final _firestore = FirebaseFirestore.instance;

  Future<List<Category>> getCategoriesAndProducts(String incentiveTitle) async {
    try {
      var incentiveDoc =
          await _firestore.collection('incentives').doc(incentiveTitle).get();

      if (!incentiveDoc.exists) {
        throw FirebaseException(
          plugin: 'No incentive:',
          message: "Incentive not asssigned.",
        );
      }

      var data = await incentiveDoc.reference.collection('categories').get();

      final lis = data.docs.map((e) => Category.fromJson(e.data())).toList();
      return lis;
    } catch (e) {
      rethrow;
    }
  }

  Future deleteCategory(String incentiveTitle, String category) async {
    try {
      await _firestore
          .collection('incentives')
          .doc(incentiveTitle)
          .collection('categories')
          .doc(category)
          .delete();
    } catch (e) {
      rethrow;
    }
  }

  Future saveCategory(
    String incentiveTitle,
    List<Category> categories,
    // bool update,
  ) async {
    try {
      for (Category category in categories) {
        await _firestore
            .collection('incentives')
            .doc(incentiveTitle)
            .collection('categories')
            .doc(category.categoryName)
            .set(category.toJson());
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Category>> addWithCSV(
    PlatformFile csvFile,
    String incentiveTitle,
  ) async {
    final String rawData;
    if (!web.kIsWeb) {
      final file = File(csvFile.path!);
      final rawBytes = await file.readAsBytes();
      rawData = String.fromCharCodes(rawBytes);
    } else {
      final rawBytes = csvFile.bytes;
      rawData = String.fromCharCodes(rawBytes!);
    }

    List categories = CsvToListConverter().convert(rawData);
    List subList = categories.sublist(1);

    Map<String, dynamic> json = {};
    for (List categoryRow in subList) {
      final category = categoryRow[0];

      if (!json.containsKey(category)) {
        json[category] = {
          'modified': FieldValue.serverTimestamp(),
          'category': category,
          'products': {},
        };
      }

      json[category]['products'].addAll({
        categoryRow[1]: {
          'incentiveAmt': double.parse(categoryRow[2].toString()),
          'comboAmt': double.parse(categoryRow[3].toString()),
          'agingAmt': double.parse(categoryRow[4].toString()),
        },
      });
    }
    List<Category> categoriesAndProducts = [];

    categoriesAndProducts =
        json.entries.map((e) => Category.fromJson(e.value)).toList();

    for (var category in json.entries) {
      await _firestore
          .collection('incentives')
          .doc(incentiveTitle)
          .collection('categories')
          .doc(category.key)
          .set(category.value);
    }
    return categoriesAndProducts;
  }
}
