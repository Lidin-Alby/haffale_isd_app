import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/features%20new/team_management/domain/entities/team.dart';

class TeamModel extends Team {
  TeamModel({
    required super.id,
    required super.managerId,
    required super.managerName,
    super.membersCount,
    super.modifiedAt,
  });

  factory TeamModel.fromJson(json) {
    return TeamModel(
      id: json['id'],
      managerId: json['managerId'],
      managerName: json['managerName'],
      membersCount: json['membersCount'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'managerId': managerId,
      'managerName': managerName,
      'modifiedAt': FieldValue.serverTimestamp(),
    };
  }

  factory TeamModel.fromEntity(Team team) {
    return TeamModel(
      id: team.id,
      managerId: team.managerId,
      managerName: team.managerName,
      modifiedAt: team.modifiedAt,
      membersCount: team.membersCount,
    );
  }
  TeamModel copyWith({
    String? id,
    String? managerId,
    String? managerName,
    DateTime? modifiedAt,
    int? membersCount,
  }) {
    return TeamModel(
      id: id ?? this.id,
      managerId: managerId ?? this.managerId,
      managerName: managerName ?? this.managerName,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      membersCount: membersCount ?? this.membersCount,
    );
  }
}
