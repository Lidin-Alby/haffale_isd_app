import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';

class IncentiveModel extends Incentive {
  IncentiveModel({super.categoryCount, required super.name, required super.id});

  factory IncentiveModel.fromJson(json, int categoryCount) {
    return IncentiveModel(
      categoryCount: categoryCount,
      name: json['name'],
      id: json['id'],
    );
  }

  Incentive toEntity(IncentiveModel incetiveModel) {
    return Incentive(name: incetiveModel.name, id: incetiveModel.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'modified': FieldValue.serverTimestamp()};
  }

  factory IncentiveModel.fromEntity(Incentive incentive) {
    return IncentiveModel(name: incentive.name, id: incentive.id);
  }

  IncentiveModel copyWith({String? name, String? id}) {
    return IncentiveModel(name: name ?? this.name, id: id ?? this.id);
  }
}
