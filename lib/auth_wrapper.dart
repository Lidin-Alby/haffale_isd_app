import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:isd_application/screens/admin_home_screen.dart';
import 'package:isd_application/screens/login_screen.dart';
import 'package:isd_application/screens/user_home_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    Future<String?> fetchUserRole(String uid) async {
      try {
        DocumentSnapshot userDoc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (userDoc.exists) {
          return userDoc.get('role') as String?;
        }
      } catch (e) {
        print("Error fetching user role: $e");
      }
      return null;
    }

    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final user = snapshot.data;

            return FutureBuilder<String?>(
              future: fetchUserRole(user!.uid),
              builder: (context, roleSnapshot) {
                if (roleSnapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: const CircularProgressIndicator());
                }
                final userRole = roleSnapshot.data;
                if (userRole == 'admin') {
                  return AdminHomeScreen();
                } else if (userRole == 'user') {
                  return UserHomeScreen();
                } else {
                  return const Text('Unknown User Role');
                }
              },
            );
          } else {
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
