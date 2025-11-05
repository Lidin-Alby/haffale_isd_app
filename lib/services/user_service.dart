import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';

class UserService {
  final _firestore = FirebaseFirestore.instance;
  Future<List<MyUser>> getAllUsers() async {
    var users =
        await _firestore
            .collection('users')
            .where('role', isEqualTo: 'test-user')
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
              soldProductsSnap.docs.map((e) => Bill.fromJson(e, e.id)).toList();
          return u;
        }).toList();

    List<MyUser> myUsers = await Future.wait(futureUsers);

    return myUsers;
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
}
