import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/bill_details_screen.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/bill_details_screen_manager.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/utils/bill_status_colors.dart';
import 'package:isd_application/shared/entities/my_user.dart';

class BillCard extends StatelessWidget {
  const BillCard({super.key, required this.bill, this.promoter});
  final Bill bill;
  final MyUser? promoter;

  @override
  Widget build(BuildContext context) {
    bool isSpot = bill.forSpot;
    var (fore, back) = BillStatusColors.getColor(bill.billStatus);

    return InkWell(
      onTap: () {
        final authState = context.read<AuthBloc>().state;
        final role = authState is AuthSuccess ? authState.myUser.role : null;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) =>
                    role == Role.manager
                        ? BillDetailsScreenManager(
                          invoiceId: bill.invoiceId,
                          promoter: promoter!,
                        )
                        : BillDetailsScreen(bill: bill),
          ),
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
                              color: back,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(
                              Icons.receipt_long_outlined,
                              color: fore,
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(left: 16, right: 12),
                            child: Icon(
                              bill.forSpot ? Icons.stars : Icons.person_outline,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                bill.invoiceId,
                                style: myFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(DateFormat('MMM dd').format(bill.soldDate)),
                            ],
                          ),
                          Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                bill.totalBillIncentive.toString(),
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
                                  color: back,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  bill.billStatus.name.toUpperCase(),
                                  style: myFont.copyWith(
                                    fontSize: 10,
                                    color: fore,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      if (isSpot)
                        Column(
                          children: [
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
                                          color: Color.fromARGB(
                                            255,
                                            96,
                                            106,
                                            121,
                                          ),
                                        ),
                                      ),
                                      TextSpan(
                                        text: bill.spotName,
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
