import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/shared/models/my_user_model.dart';

abstract class AssignIncentiveRemoteDatasource {
  Future<List<MyUserModel>> getAllPromoters();
  Future<String> assignIncentiveToPromoter(
    List<String> uid,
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
    String incentiveName,
  ) async {
    try {
      final batch = firestore.batch();
      for (var uid in uids) {
        final docRef = firestore.collection('users').doc(uid);
        batch.update(docRef, {'incentivename': incentiveName});
      }
      await batch.commit();
      return incentiveName;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<MyUserModel>> getAllPromoters() async {
    try {
      final docsSnapshot =
          await firestore
              .collection('users')
              .where('role', isEqualTo: 'user')
              .get();
      return docsSnapshot.docs
          .map((doc) => MyUserModel.fromJson(doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
