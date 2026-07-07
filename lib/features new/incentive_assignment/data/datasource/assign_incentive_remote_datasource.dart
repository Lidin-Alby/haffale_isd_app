import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';

abstract class AssignIncentiveRemoteDatasource {
  Future<String> assignIncentiveToPromoter(
    List<String> uid,
    String incentiveId,
    String incentiveName,
  );
}

class AssignIncentiveRemoteDatasourceImpl
    implements AssignIncentiveRemoteDatasource {
  final FirebaseFirestore firestore;

  AssignIncentiveRemoteDatasourceImpl(this.firestore);
  @override
  Future<String> assignIncentiveToPromoter(
    List<String> uids,
    String incentiveId,
    String incentiveName,
  ) async {
    try {
      final batch = firestore.batch();
      for (var uid in uids) {
        final docRef = firestore.collection('users').doc(uid);
        batch.update(docRef, {
          'incentiveId': incentiveId,
          'incentiveName': incentiveName,
        });
      }
      await batch.commit();
      return incentiveId;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
