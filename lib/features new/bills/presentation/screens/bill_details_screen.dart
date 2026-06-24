import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_with_four.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_with_two.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/dashed_widget.dart';

class BillDetailsScreen extends StatefulWidget {
  const BillDetailsScreen({super.key});

  @override
  State<BillDetailsScreen> createState() => _BillDetailsScreenState();
}

class _BillDetailsScreenState extends State<BillDetailsScreen> {
  int turn = 0;
  bool widthInfinity = true;

  @override
  Widget build(BuildContext context) {
    if (turn % 2 == 0) {
      widthInfinity = true;
    } else {
      widthInfinity = false;
    }
    return Scaffold(
      appBar: AppBar(title: Text('Bill Details')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            spacing: 24,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xffF9F3F3),
                  border: Border.all(color: Color(0xffE6B2B2)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.error_outline_rounded, color: Color(0xffBA1A1A)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 6,
                        children: [
                          Text(
                            'REJECTION REMARK',
                            style: myFont.copyWith(
                              color: Color(0xffBA1A1A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'The uploaded invoice image is too blurry to read the product details and total amount clearly. Please resubmit with a clearer photo.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xffDBE1FF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xffB4C5F8)),
                ),
                child: Row(
                  spacing: 16,
                  children: [
                    Icon(Icons.stars, color: Color(0xff1A56DB), size: 36),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SUBMISSION CATEGORY',
                          style: myFont.copyWith(
                            color: Color(0xff2C3F71),
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Spot Submission',
                          style: myFont.copyWith(
                            color: Color(0xff00174D),
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          'Submitted for: ',
                          style: myFont.copyWith(color: Color(0xff00174D)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  // spacing: 16,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Lulu Hypermarket',
                                  style: myFont.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text('Kottayam'),
                              ],
                            ),
                            SizedBox(height: 12),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xffE5F1ED),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Paid',
                                style: myFont.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff005438),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text('Submitted on: 26/10/2026'),
                      ],
                    ),
                    SizedBox(height: 16),
                    Divider(),
                    SizedBox(height: 16),
                    Column(
                      spacing: 8,
                      children: [
                        // RowWithTwo(title: 'Submited on', value: '26/10/2026'),
                        RowWithTwo(title: 'Date', value: '26/10/2026'),
                        RowWithTwo(title: 'Invoice Id', value: 'EDR-223-HBH'),
                      ],
                    ),
                    SizedBox(height: 16),
                    Divider(),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Item',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Value',
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Qty',
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Amount',
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Divider(),
                    SizedBox(height: 12),
                    Column(
                      spacing: 12,
                      children: [
                        RowWithFour(
                          product: 'Hob',
                          value: 10000,
                          qty: 2,
                          amount: 500,
                        ),
                        RowWithFour(
                          product: 'Oven',
                          value: 14000,
                          qty: 1,
                          amount: 700,
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    DashedWidget(),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: myFont.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '₹1400',
                          style: myFont.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Invoice Document',
                    style: myFont.copyWith(fontWeight: FontWeight.w600),
                  ),
                  Stack(
                    children: [
                      RotatedBox(
                        quarterTurns: turn,
                        child: InteractiveViewer(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              'https://picsum.photos/300/200',
                              width: widthInfinity ? double.infinity : null,
                              height: widthInfinity ? null : double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: IconButton(
                          iconSize: 28,
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.4,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              turn += 1;
                            });
                          },
                          icon: Icon(
                            Icons.rotate_right_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xffE1E3E4),
                  border: Border.all(color: Color(0xff737686)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  spacing: 8,
                  children: [
                    RowWithTwo(title: 'TRANSACTION ID', value: 'TXN-1323-JHHI'),
                    RowWithTwo(title: 'PAYMENT STATUS', value: 'Deposited'),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(4),
                    ),
                    side: BorderSide(color: Color(0xffBA1A1A)),
                    foregroundColor: Color(0xffBA1A1A),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.delete_outlined),
                  label: Text('Delete Bill'),
                ),
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
