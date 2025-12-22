import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/features/dashboard/presentation/widgets/assign_incentive_dialog.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/features/details/presentation/bill_details.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/stats.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/view_invoice.dart';
import 'package:isd_application/widgets/my_snack_bar.dart';

//for admin

class UserDetails extends StatelessWidget {
  const UserDetails({super.key, required this.uid});
  final String? uid;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isLarge = width > 1200;
    // double width = MediaQuery.of(context).size.width - (36 + 28);
    TextStyle tableHeadingStyle = TextStyle(fontWeight: FontWeight.bold);
    final adminDashboardBloc = context.watch<AdminDashboardBloc>();

    final adminDashboardBlocState = adminDashboardBloc.state;
    final myUsers = (adminDashboardBlocState as AdminDashboardLoaded).myUsers;
    MyUser? myUser = myUsers.firstWhere((user) => user.uid == uid);

    List<Bill> bills = myUser.bills ?? [];
    final userDetailsBloc = context.read<UserDetailsBloc>();
    userDetailsBloc.add(InitializeBillsEvent(bills));
    Stats stats = myUser.stats!;

    return Scaffold(
      appBar: AppBar(
        title: Text('Details & Report'),
        forceMaterialTransparency: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                spacing: 6,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(myUser.incentiveName ?? 'Not Assigned'),
                  SizedBox(
                    width: 65,
                    height: 32,
                    child: OutlinedButton(
                      onPressed:
                          () => showDialog(
                            context: context,
                            builder:
                                (context) =>
                                    AssignIncentiveDialog(myUser: myUser),
                          ),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(6),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 0),
                      ),
                      child: Text('Assign'),
                    ),
                  ),
                  BlocConsumer<IncentiveBloc, IncentiveState>(
                    builder: (context, state) {
                      if (state is AssignIncentiveState) {
                        if (state.assigning) {
                          return SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 3),
                          );
                        }
                      }
                      return SizedBox();
                    },
                    listener: (context, state) {
                      if (state is AssignIncentiveState) {
                        if (state.assignError != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            mySnackBar(
                              context,
                              message: state.assignError.toString(),
                              isError: true,
                            ),
                          );
                        }
                        if (state.assignSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            mySnackBar(
                              context,
                              message: 'Saved Successfully',
                              isError: false,
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.fromLTRB(16, 20, 16, 16),
                // width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline_rounded,
                          size: 50,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              myUser.fullName,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            Text(
                              myUser.employeeId,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            Text(
                              myUser.email,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            Text(
                              myUser.phoneNo,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),

                            // Text(''),
                          ],
                        ),

                        Spacer(),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                        bills.isEmpty
                                            ? 0
                                            : stats.paidCount / bills.length,
                                    strokeCap: StrokeCap.round,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                    backgroundColor: Colors.grey,
                                  ),
                                ),

                                Text(
                                  '${((stats.paidCount / bills.length) * 100).toStringAsFixed(1)}%',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  '₹ ${stats.paid}  |  ',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '₹ ${stats.unpaid}',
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
                    SizedBox(height: 16),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          // width: width / 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Address:',
                                style: TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                myUser.city,
                                style: TextStyle(
                                  fontSize: 12,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12),
                        Spacer(),
                        SizedBox(
                          // width: (width / 2) - 12,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shop Name:',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),

                              myUser.shopName.isEmpty
                                  ? SizedBox(width: 20)
                                  : Text(
                                    myUser.shopName,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color:
                                          Theme.of(
                                            context,
                                          ).colorScheme.onPrimary,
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
              SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Payment Details',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).colorScheme.secondary,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      // width: width / 2,
                      child: Column(
                        spacing: 2,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Bank Name: ',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: myUser.bankName,
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Acc. No.: ',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: myUser.accountNo,
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    Spacer(),
                    SizedBox(
                      // width: (width / 2) - 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'IFSC: ',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                myUser.ifsc.isEmpty
                                    ? WidgetSpan(child: SizedBox(width: 20))
                                    : TextSpan(
                                      text: myUser.ifsc,
                                      style: TextStyle(
                                        color:
                                            Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                        fontSize: 12,
                                      ),
                                    ),
                              ],
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'UPI: ',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: myUser.upi,
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              BlocBuilder<UserDetailsBloc, UserDetailsState>(
                builder: (context, state) {
                  List<Bill> bills = state.bills;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Report',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: PopupMenuButton(
                              initialValue: state.activeBillSort,
                              icon: Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(Icons.sort),
                              ),
                              itemBuilder:
                                  (context) => [
                                    PopupMenuItem(
                                      value: BillSort.paid,
                                      onTap:
                                          () => userDetailsBloc.add(
                                            SortBillEvent(BillSort.paid),
                                          ),

                                      child: Text('Paid'),
                                    ),
                                    PopupMenuItem(
                                      value: BillSort.date,
                                      onTap:
                                          () => userDetailsBloc.add(
                                            SortBillEvent(BillSort.date),
                                          ),
                                      child: Text('Date'),
                                    ),
                                  ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: Text(
                                  'Invoice ID',
                                  style: tableHeadingStyle,
                                ),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Text('Amount', style: tableHeadingStyle),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text('Sold', style: tableHeadingStyle),
                            ),
                            Expanded(flex: 1, child: Text('')),
                          ],
                        ),
                      ),
                      Divider(height: 0),

                      ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: bills.length,
                        separatorBuilder:
                            (context, index) => Divider(height: 0),
                        itemBuilder: (context, index) {
                          Bill bill = bills[index];
                          return InkWell(
                            onTap:
                                () =>
                                    isLarge
                                        ? context.read<UserDetailsBloc>().add(
                                          OnSelectedBill(bill),
                                        )
                                        : Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => BillDetails(
                                                  bi: bill,
                                                  myUser: myUser,
                                                ),
                                          ),
                                        ),
                            child: Container(
                              color:
                                  bill.isPaid
                                      ? Colors.green[100]
                                      : bill.billStatus == 0
                                      ? Colors.red[100]
                                      : bill.billStatus == 1
                                      ? Colors.amber[200]
                                      : null,
                              child: Row(
                                children: [
                                  if (state.selectedBill == bill)
                                    Icon(Icons.check),
                                  SizedBox(width: 6),
                                  Expanded(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      child: Tooltip(
                                        message: bill.invoiceId,
                                        child: SizedBox(
                                          width: 40,
                                          child: Text(
                                            bill.invoiceId,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(
                                        bill.totalBillIncentive.toString(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      DateFormat(
                                        'MMM dd, yyyy',
                                      ).format(bill.soldDate),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: PopupMenuButton(
                                      itemBuilder:
                                          (context) => [
                                            PopupMenuItem(
                                              child: Text(
                                                bill.isPaid
                                                    ? 'Mark Unpaid'
                                                    : 'Mark Paid',
                                              ),
                                              onTap: () {
                                                userDetailsBloc.add(
                                                  MarkPaymentEvent(
                                                    myUser: myUser,
                                                    bill: bill,
                                                  ),
                                                );
                                              },
                                            ),
                                            PopupMenuItem(
                                              child: Text('View Invoice'),
                                              onTap:
                                                  () => Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder:
                                                          (
                                                            context,
                                                          ) => ViewInvoice(
                                                            invoiceUrl:
                                                                bill.invoiceUrl,
                                                          ),
                                                    ),
                                                  ),
                                            ),
                                          ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
