import 'package:flutter/material.dart';
import 'package:isd_application/models/incentive.dart';
import 'package:isd_application/screens/add_incentive_dialog.dart';
import 'package:isd_application/screens/category_and_products.dart';
import 'package:isd_application/viewModel/incentive_view_model.dart';

class IncentivesScreen extends StatefulWidget {
  const IncentivesScreen({super.key});

  @override
  State<IncentivesScreen> createState() => _IncentivesScreenState();
}

class _IncentivesScreenState extends State<IncentivesScreen> {
  late Future<List<Incentive>> _getIncentives;
  final IncentiveViewModel _incentiveViewModel = IncentiveViewModel();

  @override
  void initState() {
    _getIncentives = _incentiveViewModel.getAllIncentives();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Incentives'),
        forceMaterialTransparency: true,
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (context) => AddIncentiveDialog(),
              ).then((val) {
                if (val == true) {
                  setState(() {
                    _getIncentives = _incentiveViewModel.getAllIncentives();
                  });
                }
              });
            },
            icon: Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: FutureBuilder<List<Incentive>>(
        future: _getIncentives,
        builder: (context, AsyncSnapshot<List<Incentive>> snapshot) {
          if (snapshot.hasData) {
            List<Incentive> incentives = snapshot.data ?? [];
            if (incentives.isEmpty) {
              return Center(child: Text('No incentives added'));
            }

            return ListView.builder(
              // separatorBuilder: (context, index) => Divider(height: 0),
              itemCount: incentives.length,
              itemBuilder: (context, index) {
                Incentive incentive = incentives[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: InkWell(
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryAndProductsScreen(
                                  incentive: incentive,
                                ),
                          ),
                        ),

                    child: Ink(
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                incentives[index].incentiveTitle,
                                style: TextStyle(fontSize: 16),
                              ),
                              // if (incentive.description.isNotEmpty)
                              Text(
                                incentive.description,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
                // ListTile(
                //   title:
                //   dense: true,
                //   subtitle:
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
