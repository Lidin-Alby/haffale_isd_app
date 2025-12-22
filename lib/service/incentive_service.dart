import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/service/user_service.dart';

class IncentiveService {
  final _firestore = FirebaseFirestore.instance;
  final _userService = UserService();

  Future<List<Incentive>> getAllIncentives() async {
    try {
      var data = await _firestore.collection('incentives').get();
      return data.docs.map((e) => Incentive.fromJson(e.data())).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future addNewIncentive(Incentive incentive, String? oldIncentiveTitle) async {
    try {
      await _firestore
          .collection('incentives')
          .doc(incentive.incentiveTitle)
          .set(incentive.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future deleteIncentive(String incentiveTitle) async {
    try {
      await _firestore.collection('incentives').doc(incentiveTitle).delete();
    } catch (e) {
      rethrow;
    }
  }

  Future assignInentive(String uid, String incentive) async {
    await _userService.partialUpdateUser(uid, 'incentiveName', incentive);
  }
}
