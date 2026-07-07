import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/shared/models/my_user_model.dart';

abstract class AuthRemoteDatasource {
  Future<MyUserModel> signUp(MyUserModel newUser, String password);
  Future<MyUserModel> login(String email, String password);
  Future<void> signOut();
  Future<MyUserModel?> getCurrentUserDetails();
  Stream<User?> get watchAuthState;
  Future<void> resetPassword(String email);
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  AuthRemoteDatasourceImpl(this.firestore, this.firebaseAuth);
  @override
  Future<MyUserModel> signUp(MyUserModel newUser, String password) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: newUser.email,
        password: password,
      );
      final userModel = MyUserModel(
        role: newUser.role,
        uid: credential.user!.uid,
        email: newUser.email,
        fullName: newUser.fullName,
        phoneNo: newUser.phoneNo,
        city: newUser.city,
        district: newUser.district,
        state: newUser.state,
        shopName: newUser.shopName,
        employeeId: newUser.employeeId,
        bankName: newUser.bankName,
        accountNo: newUser.accountNo,
        ifsc: newUser.ifsc,
        upi: newUser.upi,
        isEmployee: newUser.isEmployee,
        incentiveId: newUser.incentiveId,
      );
      await firestore
          .collection('users')
          .doc(userModel.uid)
          .set(userModel.toJson());
      return userModel;
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<MyUserModel> login(String email, String password) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final doc =
          await firestore.collection('users').doc(credential.user!.uid).get();
      return MyUserModel.fromJson(doc.data());
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<MyUserModel?> getCurrentUserDetails() async {
    try {
      final firebasreUser = firebaseAuth.currentUser;
      if (firebasreUser == null) return null;
      final doc =
          await firestore.collection('users').doc(firebasreUser.uid).get();
      return MyUserModel.fromJson(doc.data());
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> signOut() {
    return firebaseAuth.signOut();
  }

  @override
  Stream<User?> get watchAuthState => firebaseAuth.authStateChanges();

  @override
  Future<void> resetPassword(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
