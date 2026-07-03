import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/models/my_user_model.dart';

abstract class UserManagementRemoteDatasource {
  Future<List<MyUserModel>> getAllUsers();
  Future<void> updateUserRole(String uid, Role updateRole);
}

class UserManagementRemoteDatasourceImpl
    implements UserManagementRemoteDatasource {
  final FirebaseFirestore firestore;

  UserManagementRemoteDatasourceImpl(this.firestore);
  @override
  Future<List<MyUserModel>> getAllUsers() async {
    try {
      final docsSnapshot = await firestore.collection('users').get();

      final userModels =
          docsSnapshot.docs
              .map((doc) => MyUserModel.fromJson(doc.data()))
              .toList();
      return userModels;
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> updateUserRole(String uid, Role updateRole) async {
    try {
      await firestore.collection('users').doc(uid).update({
        'role': updateRole.name,
      });
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
