import 'package:cloud_firestore/cloud_firestore.dart';

class Incentive {
  final String incentiveTitle;
  final String description;

  Incentive({required this.incentiveTitle, required this.description});

  factory Incentive.fromJson(json) {
    return Incentive(
      incentiveTitle: json['incentiveTitle'],
      description: json['description'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'incentiveTitle': incentiveTitle,
      'description': description,
      'modified': FieldValue.serverTimestamp(),
    };
  }
}
