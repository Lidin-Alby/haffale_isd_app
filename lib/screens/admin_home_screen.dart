import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/download_csv_dialog.dart';
import 'package:isd_application/screens/incentives_screen.dart';
import 'package:isd_application/screens/signup_screen.dart';
import 'package:isd_application/screens/user_details_screen.dart';
import 'package:isd_application/viewModel/user_view_model.dart';
import 'package:isd_application/widgets/my_small_tab_button.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen>
    with SingleTickerProviderStateMixin {
  ValueNotifier<int> selectedIndex = ValueNotifier(0);
  ValueNotifier<bool> add = ValueNotifier(false);
  double paid = 25000;
  double pending = 10000;
  double totalIncentive = 100000;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  final UserViewModel _userViewModel = UserViewModel();
  late Future<List<MyUser>> _getAllUsers;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300), // Animation duration
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic, // A smooth curve for the sliding motion
      ),
    );

    // Listen to changes in 'showMiniFabs' to trigger the animation
    add.addListener(() {
      if (add.value) {
        _controller.forward(); // Play animation forward (slide down into view)
      } else {
        _controller
            .reverse(); // Play animation in reverse (slide up out of view)
      }
    });

    _getAllUsers = _userViewModel.getAllUsers();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> signOut() async {
      await FirebaseAuth.instance.signOut();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('DashBoard'),
        forceMaterialTransparency: true,
        actions: [
          IconButton(
            onPressed:
                () => showDialog(
                  context: context,
                  builder: (context) => DownloadCsvDialog(),
                ),
            icon: Icon(Icons.file_download_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),

        child: Column(
          children: [
            ValueListenableBuilder(
              valueListenable: selectedIndex,
              builder: (context, value, child) {
                return Row(
                  spacing: 12,
                  children: [
                    MySmallTabButton(
                      label: 'Employee',
                      selected: selectedIndex.value == 0,
                      onTap: (value) {
                        if (value) {
                          selectedIndex.value = 0;
                        }
                      },
                    ),
                    MySmallTabButton(
                      label: 'Promotor',
                      selected: selectedIndex.value == 1,
                      onTap: (value) {
                        if (value) {
                          selectedIndex.value = 1;
                        }
                      },
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 12),
            SingleChildScrollView(
              child: Row(
                spacing: 6,
                children: [
                  FilterChip(
                    visualDensity: VisualDensity.compact,
                    showCheckmark: false,
                    label: Text('Pending'),
                    onSelected: (value) {},
                    selected: true,
                    shape: StadiumBorder(),
                  ),
                  FilterChip(
                    visualDensity: VisualDensity.compact,
                    showCheckmark: false,
                    label: Text('Paid'),
                    onSelected: (value) {},
                    selected: false,
                    shape: StadiumBorder(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: FutureBuilder(
                future: _getAllUsers,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    List<MyUser> users = snapshot.data!;
                    if (users.isEmpty) {
                      return Center(child: Text('No users added'));
                    }
                    return ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        MyUser user = users[index];
                        return InkWell(
                          onTap:
                              () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) =>
                                          UserDetailsScreen(user: user),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.fullName,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),

                                    Text(
                                      user.employeeId ?? user.shopName,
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
                                            value: paid / totalIncentive,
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
                                              '40',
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
                                          '₹ 25,000  |  ',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          '₹ 3,000',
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
                    );
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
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

// class ArcPaint extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint =
//         Paint()
//           ..color = Colors.red
//           ..style =
//               PaintingStyle
//                   .stroke // Use stroke for an arc
//           ..strokeWidth = 5.0;
//     final rect = Rect.fromCenter(
//       center: Offset(size.width / 2, size.height / 2),
//       width: size.width,
//       height: size.height,
//     );

//     final startAngle = -math.pi / 2; // -90 degrees (top)
//     final sweepAngle = math.pi;
//     canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return false;
//   }
// }
