import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isd_application/features/admin/data/filter.dart';
import 'package:isd_application/features/user/presentation/user_details.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/providers/filter_provider.dart';
import 'package:isd_application/providers/stats_provider.dart';
import 'package:isd_application/providers/user_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allUsers = ref.watch(userListProvider);
    final activeFilters = ref.watch(filterProvider);
    final filterService = ref.read(filterProvider.notifier);
    final stats = ref.watch(statsProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Admin Home')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 6,
                children:
                    Filter.values
                        .map(
                          (e) => FilterChip(
                            visualDensity: VisualDensity.compact,
                            showCheckmark: false,
                            label: Text(
                              e.name[0].toUpperCase() + e.name.substring(1),
                              style: TextStyle(fontSize: 12),
                            ),
                            onSelected: (value) {
                              if (!value && activeFilters.length > 1) {
                                filterService.removeFilter(e);
                              } else {
                                filterService.addFilter(e);
                              }
                            },
                            selected: activeFilters.contains(e),
                            shape: StadiumBorder(),
                          ),
                        )
                        .toList(),
              ),
            ),
            SizedBox(height: 12),
            switch (allUsers) {
              AsyncData<List<MyUser>>(value: final users) =>
                users
                        .where((user) => filterService.applyFilter(user))
                        .toList()
                        .isEmpty
                    ? Expanded(child: Center(child: Text('No users found')))
                    : Expanded(
                      child: ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          MyUser user = users[index];
                          List<Bill> bills = user.bills ?? [];
                          double paid = stats.getTotalIncentivePaid(bills);
                          double unpaid = stats.getTotalIncentiveUnpaid(bills);
                          double totalIncetive = paid + unpaid;

                          return InkWell(
                            onTap:
                                () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => UserDetails(myUser: user),
                                  ),
                                ),
                            borderRadius: BorderRadius.circular(12),
                            child: Ink(
                              padding: EdgeInsets.fromLTRB(12, 16, 16, 10),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.secondary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.person_outline_rounded, size: 50),
                                  SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        user.fullName,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                      ),

                                      Text(
                                        user.employeeId,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      Text(
                                        user.email,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                      Text(
                                        user.phoneNo,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  Spacer(),

                                  Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          SizedBox(
                                            height: 65,
                                            width: 65,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 8,
                                              value:
                                                  totalIncetive == 0
                                                      ? 0
                                                      : paid / unpaid,
                                              strokeCap: StrokeCap.round,
                                              backgroundColor: Colors.white,
                                            ),
                                          ),

                                          Column(
                                            children: [
                                              Text(
                                                'Units',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                stats
                                                    .getTotalQty(bills)
                                                    .toString(),
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Text(
                                            '₹ $paid  |  ',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            '₹ $unpaid',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.red[700],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
              AsyncError<List<MyUser>>(error: final error) => Expanded(
                child: Center(child: Text(error.toString())),
              ),
              AsyncLoading<List<MyUser>>() => Expanded(
                child: Center(child: CircularProgressIndicator()),
              ),
            },
          ],
        ),
      ),
    );
  }
}
