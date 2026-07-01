import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:isd_application/screens/admin_home_screen.dart';
import 'package:isd_application/screens/login_screen.dart';
import 'package:isd_application/screens/update_download_dialog.dart';
import 'package:isd_application/screens/user_home_screen.dart';
import 'package:isd_application/user_info.dart';
import './key.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    Future<String?> fetchUserRole(String uid) async {
      try {
        DocumentSnapshot userDoc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (userDoc.exists) {
          userRole = userDoc.get('role') as String?;
          return userRole;
        }
      } catch (e) {
        print("Error fetching user role: $e");
      }
      return null;
    }

    checkUpdate() async {
      try {
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        String currentVersion = packageInfo.version;

        String owner = 'Lidin-Alby';
        String repo = 'haffale_isd_app';
        var res = await http.get(
          Uri.parse(
            'https://api.github.com/repos/$owner/$repo/releases/latest',
          ),
          headers: {'Authorization': 'Bearer $GITHUB_TOKEN'},
        );
        if (res.statusCode == 200) {
          final Map<String, dynamic> releaseData = json.decode(res.body);
          String latestVersion = releaseData['tag_name'];

          if (latestVersion.startsWith('v') || latestVersion.startsWith('V')) {
            latestVersion = latestVersion.substring(1);
          }

          if (latestVersion.compareTo(currentVersion) > 0) {
            // showDialog(
            //   context: context,
            //   builder:
            //       (context) => UpdateDownloadDialog(releaseData: releaseData),
            // );
          } else {
            print('You are on the latest version.');
          }
        } else {
          print('Failed to check for updates. Status code: ${res.statusCode}');
        }
      } catch (e) {
        print(e);
      }
    }

    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            checkUpdate();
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
                } else if (userRole == 'user' || userRole == 'test-user') {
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
