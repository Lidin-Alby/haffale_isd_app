import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isd_application/models/bill.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/providers/stats_provider.dart';
import 'package:isd_application/providers/user_provider.dart';

class UserDetails extends ConsumerWidget {
  const UserDetails({required this.myUser, super.key});
  final MyUser myUser;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    double width = MediaQuery.of(context).size.width - (36 + 28);

    final userAsync = ref.watch(singleUserProvider(myUser.uid));
    final stats = ref.watch(statsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('user Details')),
      body: userAsync.when(
        data: (user) {
          List<Bill> bills = user.bills ?? [];
          double paid = stats.getTotalIncentivePaid(bills);
          double unpaid = stats.getTotalIncentiveUnpaid(bills);
          double totalIncetive = paid + unpaid;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    spacing: 6,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(user.incentiveName ?? 'Not Assigned'),
                      SizedBox(
                        width: 65,
                        height: 32,
                        child: OutlinedButton(
                          onPressed:
                              () => showDialog(
                                context: context,
                                builder:
                                    (context) => IncentiveAssignDialog(
                                      assignIncentive: (value) async {
                                        setState(() {
                                          user.incentiveName = value;
                                        });
                                        Navigator.pop(context);
                                        try {
                                          await _userViewModel.updateUser(
                                            user.uid,
                                            user,
                                          );
                                          mySnackBar(
                                            context,
                                            message: 'Saved Successfully',
                                            isError: false,
                                          );
                                        } on FirebaseException catch (e) {
                                          if (!mounted) {
                                            mySnackBar(
                                              context,
                                              message: e.message.toString(),
                                              isError: true,
                                            );
                                          }
                                        } catch (e) {
                                          mySnackBar(
                                            context,
                                            message: e.toString(),
                                            isError: true,
                                          );
                                        }
                                      },
                                    ),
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
                                  user.fullName,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                                Text(
                                  user.employeeId,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                                Text(
                                  user.email,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                                ),
                                Text(
                                  user.phoneNo,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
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
                                            totalIncetive == 0
                                                ? 0
                                                : paid / totalIncetive,
                                        strokeCap: StrokeCap.round,
                                        color:
                                            Theme.of(
                                              context,
                                            ).colorScheme.onPrimary,
                                        backgroundColor: Colors.grey,
                                      ),
                                    ),

                                    Column(
                                      children: [
                                        Text(
                                          'Units',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Theme.of(
                                                  context,
                                                ).colorScheme.onPrimary,
                                          ),
                                        ),
                                        Text(
                                          stats.getTotalQty(bills).toString(),
                                          style: TextStyle(
                                            color:
                                                Theme.of(
                                                  context,
                                                ).colorScheme.onPrimary,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  children: [
                                    Text(
                                      '₹ $totalIncetive  |  ',
                                      style: TextStyle(
                                        color:
                                            Theme.of(
                                              context,
                                            ).colorScheme.onPrimary,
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
                        SizedBox(height: 16),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: width / 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Address:',
                                    style: TextStyle(
                                      color:
                                          Theme.of(
                                            context,
                                          ).colorScheme.onPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    user.city,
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
                            SizedBox(width: 12),
                            SizedBox(
                              width: (width / 2) - 12,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Shop Name:',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color:
                                          Theme.of(
                                            context,
                                          ).colorScheme.onPrimary,
                                    ),
                                  ),
                                  Text(
                                    user.shopName,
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
                          width: width / 2,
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
                                            Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: user.bankName,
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
                                      text: 'Acc. No.: ',
                                      style: TextStyle(
                                        color:
                                            Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: user.accountNo,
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
                            ],
                          ),
                        ),
                        SizedBox(width: 12),
                        SizedBox(
                          width: (width / 2) - 12,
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
                                            Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: user.ifsc,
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
                                            Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: user.upi,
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Column(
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
                              initialValue: sort,
                              onSelected: (value) {
                                setState(() {
                                  sort = value;
                                });
                              },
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
                                    // PopupMenuItem(
                                    //   value: 'name',
                                    //   onTap: () {
                                    //     setState(() {
                                    //     bills.  soldProducts.sort(
                                    //         (a, b) => a.productName.compareTo(
                                    //           b.productName,
                                    //         ),
                                    //       );
                                    //     });
                                    //   },
                                    //   child: Text('Name'),
                                    // ),
                                    PopupMenuItem(
                                      value: 'paid',
                                      onTap: () {
                                        setState(() {
                                          bills.sort(
                                            (a, b) => a.isPaid ? 1 : -1,
                                          );
                                        });
                                      },
                                      child: Text('Paid'),
                                    ),
                                    PopupMenuItem(
                                      value: 'date',
                                      onTap: () {
                                        setState(() {
                                          bills.sort(
                                            (a, b) => a.soldDate.compareTo(
                                              b.soldDate,
                                            ),
                                          );
                                        });
                                      },
                                      child: Text('Date'),
                                    ),
                                  ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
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
                              flex: 1,
                              child: Text('Items', style: tableHeadingStyle),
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
                                () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => BillDetailsScreen(
                                          bill: bill,
                                          dealer: user,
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
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(
                                        _categoryAndProductViewModel
                                            .getTotalQty(bill.soldProducts)
                                            .toString(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(
                                        _categoryAndProductViewModel
                                            .getOneBillIncentiveAmt(
                                              bill.soldProducts,
                                            )
                                            .toString(),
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
                                              onTap: () async {
                                                await _userViewModel
                                                    .updateSoldProduct(
                                                      user.uid,
                                                      bill.invoiceId,
                                                      'isPaid',
                                                      !bill.isPaid,
                                                    );
                                                _userViewModel.markPaid(
                                                  bills,
                                                  index,
                                                );
                                                setState(() {
                                                  // soldProducts[i].isPaid =
                                                  //     soldProducts[i].isPaid;

                                                  refresh();
                                                });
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
                  ),
                ],
              ),
            ),
          );
        },
        error: (error, stackTrace) => Text(error.toString()),
        loading: () => CircularProgressIndicator(),
      ),
    );
  }
}
