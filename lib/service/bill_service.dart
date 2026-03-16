import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/service/auth_service.dart';

class BillService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;
  final _authService = AuthService();

  Future<Uint8List?> compressImage(XFile invoice) async {
    final targetSize = 100 * 1024;
    Uint8List? fileBytes = await invoice.readAsBytes();
    Uint8List? compressed = fileBytes;
    int quality = 80;
    while (quality >= 15 && compressed!.lengthInBytes > targetSize) {
      compressed = await FlutterImageCompress.compressWithList(
        fileBytes,
        quality: quality,
      );

      quality -= 5;
    }
    return compressed;
  }

  UploadTask uploadInvoice(Uint8List compressed, String fileName) {
    final storageRef = _firebaseStorage.ref();
    String file = 'invoices/$fileName';
    return storageRef.child(file).putData(compressed);
  }

  Future addNewEntry(Bill bill) async {
    try {
      String? uid = _authService.getCurrentUserUid();

      var entry = bill.toJson();
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(Uri.encodeComponent(bill.invoiceId))
          .set(entry);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Bill>> fetchBills(
    String uid, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      var saleRef = _firestore.collection('users').doc(uid).collection('sales');
      Query query = saleRef;
      if (startDate != null) {
        query = query.where(
          'soldDate',
          isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
        );
      }
      if (endDate != null) {
        query = query.where(
          'soldDate',
          isLessThanOrEqualTo: Timestamp.fromDate(endDate),
        );
      }

      QuerySnapshot querySnapshot = await query.orderBy('soldDate').get();
      List<Bill> bills =
          querySnapshot.docs.map((e) => Bill.fromJson(e, e.id)).toList();
      bills.sort((a, b) => a.uploadDate!.compareTo(b.uploadDate!));
      return bills;
    } catch (e) {
      rethrow;
    }
  }

  Future markIncentivePayment(String uid, String invoiceId, bool update) async {
    await updateBillData(uid, invoiceId, 'isPaid', update);
  }

  Future deleteBillEntry(String uid, Bill bill) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(Uri.encodeComponent(bill.invoiceId))
          .delete();
      final storageRef = FirebaseStorage.instance.ref();
      final fileRef = storageRef.child('invoices/${bill.fileName}');
      try {
        await fileRef.delete();
      } on FirebaseException catch (e) {
        if (e.code == 'object-not-found') {
          return;
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future updateBillData(
    String uid,
    String invoiceId,
    String field,
    dynamic value,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(Uri.encodeComponent(invoiceId))
          .update({field: value});
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> changeBillStatus(
    String uid,
    String docId,
    int status,
    String remarks,
  ) async {
    final mail = _authService.getCurrentUserMail();
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('sales')
          .doc(Uri.encodeComponent(docId))
          .update({
            'billStatus': status,
            'approvedBy': mail,
            'remarks': remarks,
          });
    } catch (e) {
      rethrow;
    }
    return mail;
  }
}
