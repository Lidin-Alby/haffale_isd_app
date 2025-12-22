import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:isd_application/models/user.dart';

class AuthService {
  final _firebaseAuth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  String? getCurrentUserMail() {
    try {
      final User? user = _firebaseAuth.currentUser;
      return user?.email;
    } catch (e) {
      rethrow;
    }
  }

  String? getCurrentUserUid() {
    try {
      final User? user = _firebaseAuth.currentUser;
      return user?.uid;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> login(String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  Stream<User?> authStatusChange() {
    return _firebaseAuth.authStateChanges();
  }

  Future<String?> fetchUserRole(String uid) async {
    try {
      DocumentSnapshot userDoc =
          await _firestore.collection('users').doc(uid).get();
      if (userDoc.exists) {
        return userDoc.get('role') as String?;
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future sigupUser(MyUser myUser, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(
            email: myUser.email,
            password: password,
          );
      try {
        String uid = userCredential.user!.uid;
        myUser.uid = uid;

        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .set(myUser.toJson());
      } catch (e) {
        await userCredential.user!.delete();

        throw Exception("Signup failed: Database error. Please try again.");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future forgotPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }

  Future logout() async {
    await _firebaseAuth.signOut();
  }
}
