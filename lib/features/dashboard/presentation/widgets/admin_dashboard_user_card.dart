import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/models/stats.dart';
import 'package:isd_application/models/user.dart';

class AdminDashboardUserCard extends StatelessWidget {
  const AdminDashboardUserCard({super.key, required this.user});
  final MyUser user;

  @override
  Widget build(BuildContext context) {
    final state = context.read<AdminDashboardBloc>().state;
    Stats stats = user.stats ?? Stats();
    return Ink(
      padding: EdgeInsets.fromLTRB(12, 16, 16, 10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (state.selectedUser?.uid == user.uid) Icon(Icons.check),
          Icon(Icons.person_outline_rounded, size: 50),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.fullName,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),

              Text(user.employeeId, style: TextStyle(fontSize: 12)),
              Text(user.email, style: TextStyle(fontSize: 12)),
              Text(user.phoneNo, style: TextStyle(fontSize: 12)),
            ],
          ),
          Spacer(),

          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Total - ${stats.paidCount + stats.unpaidCount}',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Unpaid - ${stats.unpaidCount}',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Pending - ${stats.pendingCount}',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,

                    color: Colors.red[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
