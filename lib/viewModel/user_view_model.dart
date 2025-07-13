import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:isd_application/models/sold_product.dart';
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

  Future updateUser(String uid, MyUser myUser) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .update(myUser.toJson());
  }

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

  Future getSingleUser(String uid) async {
    var user = await _firestore.collection('users').doc(uid).get();
    return user;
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
      myUser.uid = uid;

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

  addNewEntry(String uid, SoldProduct product, XFile invoice) {
    final storageRef = FirebaseStorage.instance.ref();
    String file = 'invoices/${DateTime.now()}_${invoice.name}';
    final uploadTask = storageRef.child(file).putFile(File(invoice.path));
    uploadTask.whenComplete(() async {
      var fileRef = FirebaseStorage.instance.ref().child(file);
      String url = await fileRef.getDownloadURL();
      product.invoice = url;
      Map soldProduct = product.toJson();

      await _firestore.collection('users').doc(uid).update({
        'soldProducts': FieldValue.arrayUnion([soldProduct]),
        'updatedOn': FieldValue.serverTimestamp(),
      });
    });
  }
}
