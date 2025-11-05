import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/services/user_service.dart';

final userService = UserService();

final userListProvider = FutureProvider<List<MyUser>>((ref) async {
  return userService.getAllUsers();
});

final singleUserProvider = FutureProvider.family<MyUser, String>((
  ref,
  uid,
) async {
  return userService.getSingleUser(uid);
});
