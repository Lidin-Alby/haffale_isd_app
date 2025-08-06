import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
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
  ValueNotifier<
    ({
      MapEntry<dynamic, dynamic> mostSold,
      double paid,
      double total,
      int units,
    })?
  >
  statsNotifier = ValueNotifier(null);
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
      var users =
          await _firestore
              .collection('users')
              .where('role', isEqualTo: 'user')
              .get();

      var futureUsers =
          users.docs.map((user) async {
            var soldProductsSnap =
                await _firestore
                    .collection('users')
                    .doc(user['uid'])
                    .collection('soldProducts')
                    .get();
            var u = MyUser.fromJson(user.data());

            u.soldProducts =
                soldProductsSnap.docs
                    .map((e) => SoldProduct.fromJson(e, e.id))
                    .toList();
            return u;
          }).toList();

      List<MyUser> myUsers = await Future.wait(futureUsers);
      return myUsers;
    } catch (e) {
      print(e);
    }
    return [];
  }

  Future getSingleUser(String uid) async {
    var userSnapshot = await _firestore.collection('users').doc(uid).get();
    MyUser user = MyUser.fromJson(userSnapshot);

    var soldProductsSnap =
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('soldProducts')
            .get();

    user.soldProducts =
        soldProductsSnap.docs
            .map((e) => SoldProduct.fromJson(e, e.id))
            .toList();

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

  addNewEntry(
    String uid,
    SoldProduct product,
    XFile invoice, {
    Function(double)? uploadProgress,
  }) {
    final storageRef = FirebaseStorage.instance.ref();
    String fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${invoice.name}';
    String file = 'invoices/$fileName';
    final uploadTask = storageRef.child(file).putFile(File(invoice.path));
    uploadTask.snapshotEvents.listen((event) {
      switch (event.state) {
        case TaskState.running:
          final progress = event.bytesTransferred / event.totalBytes;
          if (uploadProgress != null) {
            uploadProgress(progress);
          }
          break;
        case TaskState.paused:
          throw UnimplementedError();
        case TaskState.success:
          if (uploadProgress != null) {
            uploadProgress(100);
          }
          break;
        case TaskState.canceled:
          throw UnimplementedError();
        case TaskState.error:
          if (uploadProgress != null) {
            uploadProgress(-1);
          }
      }
    });

    uploadTask.whenComplete(() async {
      var fileRef = FirebaseStorage.instance.ref().child(file);
      String url = await fileRef.getDownloadURL();
      product.invoiceUrl = url;
      product.fileName = fileName;

      var soldProduct = product.toJson();

      await _firestore
          .collection('users')
          .doc(uid)
          .collection('soldProducts')
          .add(soldProduct);
    });
  }

  deleteEntry(String uid, SoldProduct soldProduct) async {
    try {
      final storageRef = FirebaseStorage.instance.ref();
      final fileRef = storageRef.child('invoices/${soldProduct.fileName}');
      try {
        await fileRef.delete();
      } catch (e) {
        rethrow;
      }
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('soldProducts')
          .doc(soldProduct.id)
          .delete();
    } catch (e) {
      rethrow;
    }
  }

  ({double total, double paid, MapEntry mostSold, int units}) getStats(
    List<SoldProduct> soldProducts,
  ) {
    if (soldProducts.isEmpty) {
      return (total: 0, paid: 0, mostSold: MapEntry('Nil', 0), units: 0);
    }
    Map quantities = {};
    double total = 0;
    double paid = 0;
    int units = 0;
    for (var product in soldProducts) {
      total += product.incentiveAmt * product.qty;
      units += product.qty;
      if (product.isPaid) {
        paid += product.incentiveAmt * product.qty;
      }
      quantities.update(
        product.productName,
        (value) => value + product.qty,
        ifAbsent: () => product.qty,
      );
    }

    var mostSold = quantities.entries.reduce(
      (a, b) => a.value > b.value ? a : b,
    );
    return (total: total, paid: paid, mostSold: mostSold, units: units);
  }

  void markPaid(List<SoldProduct> soldProducts, int index) {
    soldProducts[index].isPaid = !soldProducts[index].isPaid;
    var newStats = getStats(soldProducts);
    statsNotifier.value = newStats;
  }

  Future updateSoldProduct(String uid, String id, bool isPaid) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('soldProducts')
        .doc(id)
        .update({'isPaid': isPaid});
  }
}
