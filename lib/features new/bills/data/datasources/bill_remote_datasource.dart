import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/features%20new/bills/data/models/bill_model.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';

abstract class BillRemoteDatasource {
  Future<List<BillModel>> getBills(String uid);
  Future<BillModel> getBillDetails(String uid, String invoiceId);
  Future<BillModel> addBill(
    String uid,
    File invoiceFile,
    BillModel newBill,
    Function(double progress) onProgress,
  );
  Future<void> deleteBill(String uid, String invoiceId);
  Future<void> updateBillStatus(
    String uid,
    String invoiceId,
    BillStatus newStatus,
    String? remarks,
  );
}

class BillRemoteDatasourceImpl implements BillRemoteDatasource {
  final FirebaseFirestore firestore;
  final FirebaseStorage firebaseStorage;

  BillRemoteDatasourceImpl(this.firestore, this.firebaseStorage);
  @override
  Future<List<BillModel>> getBills(String uid) async {
    try {
      final snapshot =
          await firestore
              .collection('users')
              .doc(uid)
              .collection('sales')
              .get();

      final docs = snapshot.docs;
      final bills = docs.map((doc) => BillModel.fromJson(doc.data())).toList();
      return bills;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<BillModel> getBillDetails(String uid, String invoiceId) async {
    try {
      final doc =
          await firestore
              .collection('users')
              .doc(uid)
              .collection('sales')
              .doc(invoiceId)
              .get();

      return BillModel.fromJson(doc.data()!);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<BillModel> addBill(
    String uid,
    File invoiceFile,
    BillModel newBill,
    Function(double progress) onProgress,
  ) async {
    try {
      String file =
          'invoices/${DateTime.now().millisecondsSinceEpoch}_${newBill.invoiceId}';
      final storageRef = firebaseStorage.ref().child(file);
      final uploadTask = storageRef.putFile(invoiceFile);
      uploadTask.snapshotEvents.listen((event) {
        if (event.totalBytes > 0) {
          final progress = event.bytesTransferred / event.totalBytes;
          onProgress(progress);
        }
      });
      final completeTask = await uploadTask;
      final url = await completeTask.ref.getDownloadURL();
      final model = newBill.copyWith(invoiceUrl: url);
      await firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(newBill.invoiceId)
          .set(model.toJson());
      return model;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> deleteBill(String uid, String invoiceId) async {
    try {
      await firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(invoiceId)
          .delete();
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> updateBillStatus(
    String uid,
    String invoiceId,
    BillStatus newStatus,
    String? remarks,
  ) async {
    try {
      await firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(invoiceId)
          .update({'billStatus': newStatus.name, 'remarks': remarks});
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
