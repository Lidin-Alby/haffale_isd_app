import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/shared/models/my_user_model.dart';

abstract class PromotersRemoteDatasource {
  Future<List<MyUserModel>> getAllPromoters();
}

class PromotersRemoteDatasourceImpl implements PromotersRemoteDatasource {
  final FirebaseFirestore firestore;

  PromotersRemoteDatasourceImpl(this.firestore);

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
