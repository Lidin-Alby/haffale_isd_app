import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/app_info.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Container(
              height: 150,
              padding: EdgeInsets.only(left: 20, top: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Trizone ISD\n',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: appVersion,
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Material(
              color: Colors.white,
              child: Column(
                children: [
                  // ListTile(
                  //   leading: Icon(Icons.file_download_outlined),
                  //   title: Text('CSV Report'),
                  //   onTap:
                  //       () => showDialog(
                  //         context: context,
                  //         builder: (context) => DownloadCsvDialog(),
                  //       ),
                  // ),
                  ListTile(
                    leading: Icon(Icons.logout_rounded),
                    title: Text('Logout'),
                    onTap: () => context.read<AuthBloc>().add(Logout()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
