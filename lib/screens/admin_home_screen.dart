import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/widgets/my_small_tab_button.dart';
import 'package:isd_application/widgets/my_tab_button.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  ValueNotifier<int> selectedIndex = ValueNotifier(0);
  double paid = 25000;
  double pending = 10000;
  double totalIncentive = 100000;
  @override
  Widget build(BuildContext context) {
    Future<void> signOut() async {
      await FirebaseAuth.instance.signOut();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('DashBoard', style: TextStyle(fontWeight: FontWeight.w500)),

        forceMaterialTransparency: true,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),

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
            Container(
              padding: EdgeInsets.all(12),

              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.person_outline_rounded, size: 50),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lidin Alby',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      Text('58469', style: TextStyle(fontSize: 12)),
                      Text('9422477913', style: TextStyle(fontSize: 12)),

                      // Text(''),
                      Text('Units Sold: 40', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Units Sold: ',
                        style: TextStyle(
                          fontSize: 12,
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
                      Text(
                        'Paid: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₹ 25,000',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Pending: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₹ 3,000',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.red[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 16),
                  SizedBox(
                    height: 50,
                    width: 50,
                    child: CircularProgressIndicator(
                      strokeWidth: 8,
                      value: paid / totalIncentive,
                      strokeCap: StrokeCap.round,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  Column(
                    children: [
                      // SizedBox(height: 10),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Text.rich(
                      //       TextSpan(
                      //         children: [
                      //           TextSpan(text: 'Paid: '),
                      //           TextSpan(
                      //             text: '25,000',
                      //             style: TextStyle(color: Colors.green[800]),
                      //           ),
                      //         ],
                      //       ),
                      //       style: TextStyle(fontSize: 10),
                      //     ),
                      //     Text.rich(
                      //       TextSpan(
                      //         children: [
                      //           TextSpan(text: 'Pending: '),
                      //           TextSpan(
                      //             text: '3,000',
                      //             style: TextStyle(color: Colors.red[800]),
                      //           ),
                      //         ],
                      //       ),
                      //       style: TextStyle(fontSize: 10),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add_rounded),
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
