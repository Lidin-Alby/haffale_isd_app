import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';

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
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  ValueNotifier<
    ({
      double paid,
      double unPaid,
      double total,
      int totalQty,
      int unpaidCount,
      int paidCount,
      int unapprovedCount,
    })?
  >
  statsNotifier = ValueNotifier(null);
  ValueNotifier<SignupState> signUpListenable = ValueNotifier(
    SignupState.initial(),
  );

  getCurrentUserMail() {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final User? user = auth.currentUser;

    return user?.email;
  }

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
                    .collection('sales')
                    .get();
            var u = MyUser.fromJson(user.data());

            u.bills =
                soldProductsSnap.docs
                    .map((e) => Bill.fromJson(e, e.id))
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

  Future<MyUser> getSingleUser(
    String uid, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    var userSnapshot = await _firestore.collection('users').doc(uid).get();
    MyUser user = MyUser.fromJson(userSnapshot.data());
    Query<Map<String, dynamic>> soldProductsQuery = _firestore
        .collection('users')
        .doc(uid)
        .collection('sales');
    if (startDate != null && endDate != null) {
      var s = Timestamp.fromDate(startDate);
      var e = Timestamp.fromDate(endDate);

      soldProductsQuery = soldProductsQuery.where(
        'soldDate',
        isGreaterThanOrEqualTo: s,
        isLessThanOrEqualTo: e,
      );
    }

    var soldProductsSnap = await soldProductsQuery.get();

    user.bills =
        soldProductsSnap.docs.map((e) => Bill.fromJson(e, e.id)).toList();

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

  Future<void> addNewEntry(
    String uid,
    Bill product,
    XFile invoice, {
    Function(double, {String? message})? uploadProgress,
  }) async {
    final targetSize = 100 * 1024;
    Uint8List? fileBytes = await invoice.readAsBytes();
    Uint8List? compressed = await invoice.readAsBytes();
    int quality = 80;
    while (quality >= 15 && compressed!.lengthInBytes > targetSize) {
      // loop++;
      compressed = await FlutterImageCompress.compressWithList(
        fileBytes,
        quality: quality,
      );

      quality -= 5;
    }

    try {
      final storageRef = FirebaseStorage.instance.ref();
      String fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${invoice.name}';
      String file = 'invoices/$fileName';
      final uploadTask = storageRef.child(file).putData(fileBytes);
      uploadTask.snapshotEvents.listen((event) {
        switch (event.state) {
          case TaskState.running:
            final progress = event.bytesTransferred / event.totalBytes;
            if (uploadProgress != null) {
              uploadProgress(progress);
            }
            break;
          case TaskState.paused:
            uploadProgress!(-1, message: 'pause error');
          case TaskState.success:
            break;
          case TaskState.canceled:
            uploadProgress!(-1, message: 'cancel error');

          case TaskState.error:
            if (uploadProgress != null) {
              uploadProgress(-1);
            }
        }
      });

      uploadTask.whenComplete(() async {
        try {
          var fileRef = FirebaseStorage.instance.ref().child(file);
          String url = await fileRef.getDownloadURL();
          product.invoiceUrl = url;
          product.fileName = fileName;

          var soldProduct = product.toJson();

          await _firestore
              .collection('users')
              .doc(uid)
              .collection('sales')
              .doc(product.invoiceId)
              .set(soldProduct);
          if (uploadProgress != null) {
            uploadProgress(100);
          }
        } on FirebaseException catch (e) {
          if (uploadProgress != null) {
            uploadProgress(-1, message: e.message);
          }
        }
      });
    } on FirebaseException catch (e) {
      if (uploadProgress != null) {
        uploadProgress(-1, message: e.message);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<List<MyUser>> getDataForCSV(
    DateTime startDate,
    DateTime endDate,
  ) async {
    var users =
        await _firestore
            .collection('users')
            .where('role', isEqualTo: 'user')
            .get();
    List<MyUser> myUsers = [];
    for (var user in users.docs) {
      var details = await getSingleUser(
        user['uid'],
        startDate: startDate,
        endDate: endDate,
      );
      myUsers.add(details);
    }
    return myUsers;
  }

  deleteEntry(String uid, Bill bill) async {
    try {
      final storageRef = FirebaseStorage.instance.ref();
      final fileRef = storageRef.child('invoices/${bill.fileName}');
      try {
        await fileRef.delete();
      } catch (e) {
        // print(e);
        rethrow;
      }
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(bill.invoiceId)
          .delete();
    } catch (e) {
      rethrow;
    }
  }

  void markPaid(List<Bill> bills, int index) {
    bills[index].isPaid = !bills[index].isPaid;
    var newStats = _categoryAndProductViewModel.getPaymentStats(bills);
    statsNotifier.value = newStats;
  }

  Future updateSoldProduct(
    String uid,
    String docId,
    String field,
    newValue,
  ) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('sales')
        .doc(docId)
        .update({field: newValue});
  }

  Future<String?> changeBillStatus(
    String uid,
    String docId,
    int value,
    String remarks,
  ) async {
    try {
      final mail = getCurrentUserMail();
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(docId)
          .update({
            'billStatus': value,
            'approvedBy': mail,
            'remarks': remarks,
          });
      return null;
    } on FirebaseException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }
}
