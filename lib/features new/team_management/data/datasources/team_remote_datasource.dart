import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/team_management/data/models/team_model.dart';

abstract class TeamRemoteDatasource {
  Future<TeamModel> createTeam(String uid, TeamModel team);
  Future<void> assignPromoterToManager(
    List<String> uids,
    String teamId,
    String managerName,
  );
  Future<List<TeamModel>> getTeams();
  Future<void> deleteTeam(String teamId);
}

class TeamRemoteDatasourceImpl implements TeamRemoteDatasource {
  final FirebaseFirestore firestore;

  TeamRemoteDatasourceImpl(this.firestore);
  @override
  Future<TeamModel> createTeam(String uid, TeamModel newteam) async {
    try {
      final docRef = firestore.collection('teams').doc();
      final team = newteam.copyWith(id: docRef.id, modifiedAt: DateTime.now());
      await docRef.set(team.toJson());
      await firestore.collection('users').doc(uid).update({
        'teamId': docRef.id,
      });
      return team;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> assignPromoterToManager(
    List<String> uids,
    String teamId,
    String managerName,
  ) async {
    try {
      final batch = firestore.batch();
      for (final uid in uids) {
        final docRef = firestore.collection('users').doc(uid);
        batch.update(docRef, {'teamId': teamId, 'managerName': managerName});
      }
      final teamRef = firestore.collection('teams').doc(teamId);
      batch.update(teamRef, {
        'membersCount': FieldValue.increment(uids.length),
      });
      await batch.commit();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<TeamModel>> getTeams() async {
    try {
      final docSnapshot = await firestore.collection('teams').get();
      final teams =
          docSnapshot.docs
              .map((doc) => TeamModel.fromJson(doc.data()))
              .toList();

      return teams;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> deleteTeam(String teamId) async {
    try {
      await firestore.collection('teams').doc(teamId).delete();

      return;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
