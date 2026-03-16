import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:csv/csv.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/dashboard/model/filter.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/stats.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/service/bill_service.dart';
import 'package:permission_handler/permission_handler.dart';

class UserService {
  final _firestore = FirebaseFirestore.instance;
  final _billService = BillService();

  Future<List<MyUser>> getAllUsers() async {
    try {
      var users =
          await _firestore
              .collection('users')
              .where('role', isEqualTo: 'user')
              .get();

      var futureUsers =
          users.docs.map((user) async {
            var bills = await _billService.fetchBills(user['uid']);
            var u = MyUser.fromJson(user.data());

            u.bills = bills;

            u.stats = Stats.fromBills(bills, DateTime.now());

            return u;
          }).toList();

      List<MyUser> myUsers = await Future.wait(futureUsers);

      return myUsers;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<MyUser>> getEveryUsers() async {
    try {
      var users = await _firestore.collection('users').get();

      var everyUsers =
          users.docs.map((user) {
            var u = MyUser.fromJson(user.data());

            return u;
          }).toList();
      print(everyUsers);
      return everyUsers;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<MyUser>> getActiveDeactiveUsers() async {
    try {
      var users =
          await _firestore
              .collection('users')
              .where('role', whereIn: ['out', 'user'])
              .get();

      var myUsers =
          users.docs.map((user) {
            var u = MyUser.fromJson(user.data());

            return u;
          }).toList();

      return myUsers;
    } catch (e) {
      rethrow;
    }
  }

  Future<MyUser> getSingleUser(
    String uid, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      var userSnapshot = await _firestore.collection('users').doc(uid).get();
      MyUser user = MyUser.fromJson(userSnapshot.data());
      List<Bill> bills = await _billService.fetchBills(
        uid,
        startDate: startDate,
        endDate: endDate,
      );
      List<Bill> allBills = await _billService.fetchBills(uid);

      user.bills = bills;
      user.allBills = allBills;
      user.stats = Stats.fromBills(allBills, DateTime.now());

      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future updateUser(String uid, MyUser myUser) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .update(myUser.toJson());
  }

  Future<void> toggleActiveUser(String uid, bool active) async {
    await partialUpdateUser(uid, 'role', active ? 'out' : 'user');
  }

  Future partialUpdateUser(String uid, String field, dynamic update) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        field: update,
      });
    } catch (e) {
      rethrow;
    }
  }

  bool getFilteredUsers(MyUser user, Set<UserFilter> filters) {
    List<bool Function(MyUser)> conditions = [];
    bool matchesUserType = true;

    if (filters.contains(UserFilter.employee)) {
      conditions.add((user) => user.isEmployee);
    }
    if (filters.contains(UserFilter.promotor)) {
      conditions.add((user) => !user.isEmployee);
    }

    if (conditions.isNotEmpty) {
      matchesUserType = conditions.any((condition) => condition(user));
    }
    if (!matchesUserType) {
      return false;
    }
    bool matchesPaymentStatus = true;
    if (filters.contains(UserFilter.unpaid)) {
      matchesPaymentStatus = user.bills!.any((bill) => !bill.isPaid);
    }
    if (filters.contains(UserFilter.paid)) {
      matchesPaymentStatus = user.bills!.every((bill) => bill.isPaid);
    }
    if (!matchesPaymentStatus) {
      return false;
    }
    bool matchesApprovalStatus = true;
    if (filters.contains(UserFilter.approved)) {
      matchesApprovalStatus = user.bills!.any((bill) => bill.billStatus == 1);
    }
    if (filters.contains(UserFilter.rejected)) {
      matchesApprovalStatus = user.bills!.any((bill) => bill.billStatus == 0);
    }
    if (filters.contains(UserFilter.pending)) {
      matchesApprovalStatus = user.bills!.any((bill) => bill.billStatus == -1);
    }
    if (!matchesApprovalStatus) {
      return false;
    }
    return true;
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

  downloadCSV(DateTime startDate, DateTime endDate) async {
    List<List<dynamic>> rows = [];
    List<String> headers = [
      'Date',
      'Invoice Id',
      'Employee Id',
      'Category',
      'Product',
      'Qty',
      'Incentive',
      'value',
      'status',
      'payment',
      'updated by',
      'Name',
      'Phone',
      'Shop',
      'City',
      'District',
      'State',
      'Bank Name',
      'IFSC',
      'Account No',
      'upi',
      'Email',
      'Invoice Url',
    ];
    if (!kIsWeb && Platform.isAndroid) {
      var status = await Permission.manageExternalStorage.request();

      if (!status.isGranted) {
        return;
      }
    }

    List<MyUser> myUsers = [];
    myUsers = await getDataForCSV(startDate, endDate);

    rows.add(headers);
    for (MyUser user in myUsers) {
      for (Bill bill in user.bills ?? []) {
        for (SoldProduct soldProduct in bill.soldProducts) {
          String status;
          switch (bill.billStatus) {
            case 0:
              status = 'rejected';
              break;
            case 1:
              status = 'approved';
              break;
            default:
              status = 'pending';
          }
          rows.add([
            DateFormat('dd-MM-yyyy').format(bill.soldDate),
            bill.invoiceId,
            user.employeeId,
            soldProduct.categoryName,
            soldProduct.productName,
            soldProduct.qty,
            soldProduct.incentiveAmt,
            soldProduct.value,
            status,
            bill.isPaid ? 'paid' : 'unpaid',
            bill.approvedBy ?? '',
            user.fullName,
            user.phoneNo,
            user.shopName,
            user.city,
            user.district,
            user.state,
            user.bankName,
            user.ifsc,
            user.accountNo,
            user.upi,
            user.email,
            bill.invoiceUrl,
          ]);
        }
      }
    }
    String csv = ListToCsvConverter().convert(rows);

    final String filename =
        'Data (${DateFormat('dd.mm.yy').format(startDate)}-${DateFormat('dd.mm.yy').format(endDate)})_${DateTime.now().millisecondsSinceEpoch}.csv'; // Unique filename
    if (kIsWeb) {
      await FileSaver.instance.saveFile(
        name: filename,
        bytes: Uint8List.fromList(csv.codeUnits),
        fileExtension: 'csv',
        mimeType: MimeType.csv,
      );
    } else {
      final String path = '/storage/emulated/0/Download/$filename';

      final File file = File(path);
      await file.writeAsString(csv);

      return path;
    }

    return null;
  }
}
