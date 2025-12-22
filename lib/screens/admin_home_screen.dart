import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/download_csv_dialog.dart';
import 'package:isd_application/screens/incentives_screen.dart';
import 'package:isd_application/screens/signup_screen.dart';
import 'package:isd_application/screens/user_details_screen.dart';
import 'package:isd_application/user_info.dart';
import 'package:isd_application/viewModel/category_and_product_view_model.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:isd_application/widgets/user_details_web.dart';

enum Filter { employee, promotor, pending, approved, rejected, paid, unpaid }

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen>
    with SingleTickerProviderStateMixin {
  ValueNotifier<bool> add = ValueNotifier(false);

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  Set<Filter> filter = {Filter.employee};

  final UserViewModel _userViewModel = UserViewModel();
  final CategoryAndProductViewModel _categoryAndProductViewModel =
      CategoryAndProductViewModel();
  late Future<List<MyUser>> _getAllUsers;
  MyUser? selectedUser;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300), // Animation duration
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    add.addListener(() {
      if (add.value) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });

    _getAllUsers = _userViewModel.getAllUsers();

    super.initState();
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('DashBoard'), forceMaterialTransparency: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),

        child: Row(
          children: [
            Expanded(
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
                                    e.name[0].toUpperCase() +
                                        e.name.substring(1),
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  onSelected: (value) {
                                    setState(() {
                                      if (!value && filter.length > 1) {
                                        filter.remove(e);
                                      } else {
                                        filter.add(e);
                                      }
                                    });
                                  },
                                  selected: filter.contains(e),
                                  shape: StadiumBorder(),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                  SizedBox(height: 8),
                  FutureBuilder(
                    future: _getAllUsers,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        List<MyUser> users = snapshot.data!;
                        List<bool Function(MyUser)> conditions = [];

                        if (filter.contains(Filter.employee)) {
                          conditions.add((user) => user.isEmployee);
                        }
                        if (filter.contains(Filter.promotor)) {
                          conditions.add((user) => !user.isEmployee);
                        }

                        if (conditions.isNotEmpty) {
                          users =
                              users.where((user) {
                                return conditions.any(
                                  (condition) => condition(user),
                                );
                              }).toList();
                        }

                        if (filter.contains(Filter.unpaid)) {
                          users =
                              users
                                  .where(
                                    (element) => element.bills!.any(
                                      (element) => element.isPaid == false,
                                    ),
                                  )
                                  .toList();
                        }
                        if (filter.contains(Filter.paid)) {
                          users =
                              users
                                  .where(
                                    (element) => element.bills!.every(
                                      (element) => element.isPaid == true,
                                    ),
                                  )
                                  .toList();
                        }
                        if (filter.contains(Filter.approved)) {
                          users =
                              users
                                  .where(
                                    (element) => element.bills!.any(
                                      (element) => element.billStatus == 1,
                                    ),
                                  )
                                  .toList();
                        }
                        if (filter.contains(Filter.rejected)) {
                          users =
                              users
                                  .where(
                                    (element) => element.bills!.any(
                                      (element) => element.billStatus == 0,
                                    ),
                                  )
                                  .toList();
                        }
                        if (filter.contains(Filter.pending)) {
                          users =
                              users
                                  .where(
                                    (element) => element.bills!.any(
                                      (element) => element.billStatus == -1,
                                    ),
                                  )
                                  .toList();
                        }

                        if (users.isEmpty) {
                          return Expanded(
                            child: Center(child: Text('No users added')),
                          );
                        }
                        return Expanded(
                          child: ListView.builder(
                            itemCount: users.length,
                            itemBuilder: (context, index) {
                              MyUser user = users[index];

                              return ValueListenableBuilder(
                                valueListenable: _userViewModel.statsNotifier,
                                builder: (context, value, child) {
                                  var stats = _categoryAndProductViewModel
                                      .getPaymentStats(user.bills!);
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 4,
                                    ),
                                    child: InkWell(
                                      onTap:
                                          () =>
                                              kIsWeb
                                                  ? setState(() {
                                                    selectedUser = user;
                                                  })
                                                  : Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder:
                                                          (
                                                            context,
                                                          ) => UserDetailsScreen(
                                                            user: user,
                                                            bills:
                                                                user.bills ??
                                                                [],
                                                            stats: stats,
                                                            refresh: () {
                                                              setState(() {
                                                                _getAllUsers =
                                                                    _userViewModel
                                                                        .getAllUsers();
                                                              });
                                                            },
                                                          ),
                                                    ),
                                                  ),
                                      borderRadius: BorderRadius.circular(12),
                                      child: Ink(
                                        padding: EdgeInsets.fromLTRB(
                                          12,
                                          16,
                                          16,
                                          10,
                                        ),
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color:
                                              selectedUser == user
                                                  ? Colors.grey[400]
                                                  : Theme.of(
                                                    context,
                                                  ).colorScheme.secondary,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.person_outline_rounded,
                                              size: 50,
                                            ),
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
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                Text(
                                                  user.email,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                Text(
                                                  user.phoneNo,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Spacer(),

                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8.0,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                // mainAxisAlignment:
                                                //     MainAxisAlignment
                                                //         .spaceBetween,
                                                children: [
                                                  Text(
                                                    'Total - ${stats.totalQty}',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Unpaid - ${stats.unpaidCount}',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Pending - ${stats.unapprovedCount}',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w600,

                                                      color: Colors.red[700],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        );
                      } else {
                        return Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                ],
              ),
            ),
            if (kIsWeb)
              Expanded(
                flex: 2,
                child:
                    selectedUser != null
                        ? UserDetailsWeb(
                          user: selectedUser!,
                          bills: selectedUser!.bills ?? [],
                          stats: _categoryAndProductViewModel.getPaymentStats(
                            selectedUser!.bills!,
                          ),
                          refresh: () {
                            setState(() {
                              _getAllUsers = _userViewModel.getAllUsers();
                            });
                          },
                        )
                        : Center(child: Text('No user Selected')),
              ),
          ],
        ),
      ),
      drawer: Drawer(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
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
            Expanded(
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.file_download_outlined),
                      title: Text('CSV Report'),
                      onTap:
                          () => showDialog(
                            context: context,
                            builder: (context) => DownloadCsvDialog(),
                          ),
                    ),

                    ListTile(
                      leading: Icon(Icons.logout_rounded),
                      title: Text('Logout'),
                      onTap: signOut,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: ValueListenableBuilder(
        valueListenable: add,
        builder: (context, value, child) {
          return Column(
            spacing: 6,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SlideTransition(
                position: _slideAnimation,

                child: AnimatedOpacity(
                  duration: Duration(milliseconds: 300),
                  opacity: value ? 1 : 0,
                  child: Column(
                    children: [
                      FloatingActionButton(
                        heroTag: 'Incentives',
                        mini: true,
                        onPressed:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => IncentivesScreen(),
                              ),
                            ),

                        child: Icon(Icons.attach_money_rounded),
                      ),
                      FloatingActionButton(
                        heroTag: 'addUser',
                        mini: true,
                        onPressed:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => Scaffold(
                                      appBar: AppBar(
                                        title: Text('Add User'),
                                        forceMaterialTransparency: true,
                                      ),
                                      body: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        child: SignupScreen(),
                                      ),
                                    ),
                              ),
                            ),
                        child: Icon(Icons.person_outline_rounded),
                      ),
                    ],
                  ),
                ),
              ),
              FloatingActionButton(
                heroTag: 'add',
                onPressed: () {
                  add.value = !value;
                },
                child: AnimatedRotation(
                  duration: Duration(milliseconds: 300),
                  turns: value ? 1 : 1,
                  child: Icon(value ? Icons.close : Icons.add_rounded),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
