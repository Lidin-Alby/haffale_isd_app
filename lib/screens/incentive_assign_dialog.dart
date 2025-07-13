import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/viewModel/incentive_view_model.dart';

class IncentiveAssignDialog extends StatefulWidget {
  const IncentiveAssignDialog({super.key, required this.assignIncentive});
  final Function(String value) assignIncentive;

  @override
  State<IncentiveAssignDialog> createState() => _IncentiveAssignDialogState();
}

class _IncentiveAssignDialogState extends State<IncentiveAssignDialog> {
  late Future<QuerySnapshot> incentives;
  final IncentiveViewModel _incentiveViewModel = IncentiveViewModel();

  @override
  void initState() {
    incentives = _incentiveViewModel.getAllIncentives();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: FutureBuilder<QuerySnapshot>(
        future: incentives,
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasData) {
            List<Incentive> incentives =
                snapshot.data!.docs.map((e) => Incentive.fromJson(e)).toList();
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (Incentive i in incentives)
                  FilterChip(
                    label: Text(i.incentiveTitle),
                    onSelected: (_) {
                      Navigator.pop(context);
                      widget.assignIncentive(i.incentiveTitle);
                    },
                  ),
              ],
            );
          } else {
            return SizedBox(
              height: 50,
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },
      ),
    );
  }
}
