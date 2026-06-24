import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';

abstract class AssignIncentiveRemoteDatasource {
  Future<String> assignIncentiveToPromoter(String uid, String incentiveName);
}

class AssignIncentiveRemoteDatasourceImpl
    implements AssignIncentiveRemoteDatasource {
  final FirebaseFirestore firestore;

  AssignIncentiveRemoteDatasourceImpl(this.firestore);
  @override
  Future<String> assignIncentiveToPromoter(
    String uid,
    String incentiveName,
  ) async {
    try {
      await firestore.collection('users').doc(uid).update({
        'incentiveName': incentiveName,
      });
      return incentiveName;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
