import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:isd_application/models/user.dart';

enum SignupStatus { initial, loading, error }

class SignupState {
  final SignupStatus status;
  final String? error;

  SignupState({required this.status, this.error});
  factory SignupState.initial() => SignupState(status: SignupStatus.initial);
  factory SignupState.loading() => SignupState(status: SignupStatus.loading);
  factory SignupState.error(String message) =>
      SignupState(status: SignupStatus.error, error: message);
}

class UserViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  ValueNotifier<SignupState> signUpListenable = ValueNotifier(
    SignupState.initial(),
  );

  Future<List<MyUser>> getAllUsers() async {
    try {
      var data =
          await _firestore
              .collection('users')
              .where('role', isEqualTo: 'user')
              .get();
      List docs = data.docs;
      if (docs.isNotEmpty) {
        return data.docs.map((user) => MyUser.fromJson(user.data())).toList();
      } else {
        return [];
      }
    } catch (e) {
      print(e);
    }
    return [];
  }

  Future sigupUser(MyUser myUser, String password) async {
    try {
      signUpListenable.value = SignupState.loading();
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: myUser.email,
            password: password,
          );
      // Optionally, send email verification
      // await _auth.currentUser?.sendEmailVerification();
      String uid = userCredential.user!.uid;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set(myUser.toJson());
    } on FirebaseAuthException catch (e) {
      signUpListenable.value = SignupState.error(e.message!);
    } finally {
      signUpListenable.value = SignupState.initial();
    }
  }
}
