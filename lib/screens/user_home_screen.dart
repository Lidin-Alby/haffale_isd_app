import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> signOut() async {
      await FirebaseAuth.instance.signOut();
    }

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text('User'),
          ElevatedButton(onPressed: signOut, child: const Text('Sign Out')),
        ],
      ),
    );
  }
}
