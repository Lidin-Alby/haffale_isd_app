import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/bill_details_screen.dart';

class BillCard extends StatelessWidget {
  const BillCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BillDetailsScreen()),
        );
      },
      child: Container(
        clipBehavior: Clip.antiAlias,
        // padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.secondary),
          borderRadius: BorderRadius.circular(8),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(width: 6, color: Theme.of(context).primaryColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Color(0xffC6DDD7),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(
                              Icons.receipt_long_outlined,
                              color: Color(0xff005438),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(left: 16, right: 12),
                            child: Icon(
                              Icons.person_outline,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'INV-234-13',
                                style: myFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text('Oct 18'),
                            ],
                          ),
                          Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '₹2000',
                                style: myFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 2,
                                  horizontal: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xffC6DDD7),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'APPROVED',
                                  style: myFont.copyWith(
                                    fontSize: 10,
                                    color: Color(0xff005438),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Divider(),
                      SizedBox(height: 4),
                      Row(
                        spacing: 4,
                        children: [
                          Icon(
                            Icons.subdirectory_arrow_right_rounded,
                            size: 18,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Submitted for ',
                                  style: myFont.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                    color: Color.fromARGB(255, 96, 106, 121),
                                  ),
                                ),
                                TextSpan(
                                  text: 'Mike R',
                                  style: myFont.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
