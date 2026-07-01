import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/team_management/data/models/team_model.dart';

abstract class TeamRemoteDatasource {
  Future<TeamModel> createTeam(TeamModel team);
  Future<void> assignPromoterToManager(List<String> uids, String teamId);
}

class TeamRemoteDatasourceImpl implements TeamRemoteDatasource {
  final FirebaseFirestore firestore;

  TeamRemoteDatasourceImpl(this.firestore);
  @override
  Future<TeamModel> createTeam(TeamModel newteam) async {
    try {
      final docRef = firestore.collection('teams').doc();
      final team = newteam.copyWith(id: docRef.id, modifiedAt: DateTime.now());
      await docRef.set(team.toJson());
      return team;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> assignPromoterToManager(List<String> uids, String teamId) async {
    try {
      final batch = firestore.batch();
      for (final uid in uids) {
        final docRef = firestore.collection('users').doc(uid);
        batch.update(docRef, {'teamId': teamId});
      }
      await batch.commit();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
