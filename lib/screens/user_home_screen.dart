import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/new_sold_entry_screen.dart';
import 'package:isd_application/viewModel/user_view_model.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  late Future _getUserDetails;
  late MyUser user;
  final UserViewModel _userViewModel = UserViewModel();

  @override
  void initState() {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    _getUserDetails = _userViewModel.getSingleUser(uid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> signOut() async {
      await FirebaseAuth.instance.signOut();
    }

    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: _getUserDetails,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            user = MyUser.fromJson(snapshot.data);

            return Column(
              children: [
                Text('User'),
                ElevatedButton(
                  onPressed: signOut,
                  child: const Text('Sign Out'),
                ),
              ],
            );
          } else {
            return CircularProgressIndicator();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewSoldEntryScreen(user: user),
              ),
            ),
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
