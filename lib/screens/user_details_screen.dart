import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/models/sold_product.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/screens/incentive_assign_dialog.dart';
import 'package:isd_application/viewModel/user_view_model.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({
    super.key,
    required this.user,
    required this.soldProducts,
    required this.stats,
    required this.refresh,
  });
  final MyUser user;
  final List<SoldProduct> soldProducts;
  final ({
    MapEntry<dynamic, dynamic> mostSold,
    double paid,
    double total,
    int units,
  })
  stats;
  final VoidCallback refresh;

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final UserViewModel _userViewModel = UserViewModel();
  late ({
    MapEntry<dynamic, dynamic> mostSold,
    double paid,
    double total,
    int units,
  })
  stats;
  late List<SoldProduct> soldProducts;
  @override
  void initState() {
    stats = widget.stats;
    _userViewModel.statsNotifier = ValueNotifier(widget.stats);
    soldProducts = widget.soldProducts;
    super.initState();
  }

  String? sort;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width - (36 + 28);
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
                  Text(widget.user.incentiveName ?? 'Not Assigned'),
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
                                      widget.user.incentiveName = value;
                                    });
                                    try {
                                      await _userViewModel.updateUser(
                                        widget.user.uid,
                                        widget.user,
                                      );
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text('Saved Successfully'),
                                        ),
                                      );
                                    } on FirebaseException catch (e) {
                                      if (!mounted) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(e.message.toString()),
                                          ),
                                        );
                                      }
                                    } catch (e) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(content: Text(e.toString())),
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
                              widget.user.fullName,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            if (widget.user.employeeId != null)
                              Text(
                                widget.user.employeeId!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                            Text(
                              widget.user.email,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            Text(
                              widget.user.phoneNo,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),

                            // Text(''),
                          ],
                        ),
                        Spacer(),

                        ValueListenableBuilder(
                          valueListenable: _userViewModel.statsNotifier,
                          builder: (context, value, child) {
                            return Column(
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
                                            stats.total == 0
                                                ? 0
                                                : value!.paid / value.total,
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
                                          stats.units.toString(),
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
                                      '₹ ${value!.total}  |  ',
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
                                      '₹ ${value.total - value.paid}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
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
                                      Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                widget.user.address,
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
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                              Text(
                                widget.user.shopName,
                                style: TextStyle(
                                  fontSize: 12,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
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
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: widget.user.bankName,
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
                                  text: widget.user.accountNo,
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
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: widget.user.ifsc,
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
                                  text: 'UPI: ',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: widget.user.upi,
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
                                PopupMenuItem(
                                  value: 'name',
                                  onTap: () {
                                    setState(() {
                                      soldProducts.sort(
                                        (a, b) => a.productName.compareTo(
                                          b.productName,
                                        ),
                                      );
                                    });
                                  },
                                  child: Text('Name'),
                                ),
                                PopupMenuItem(
                                  value: 'paid',
                                  onTap: () {
                                    setState(() {
                                      soldProducts.sort(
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
                                      soldProducts.sort(
                                        (a, b) =>
                                            a.soldDate.compareTo(b.soldDate),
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
                  DataTable(
                    columnSpacing: 30,
                    columns: [
                      DataColumn(label: Text('Name')),
                      DataColumn(numeric: true, label: Text('Qty')),
                      DataColumn(numeric: true, label: Text('Amount')),
                      DataColumn(label: Text('Sold')),
                      DataColumn(label: Text('')),
                    ],
                    rows: [
                      for (int i = 0; i < soldProducts.length; i++)
                        DataRow(
                          cells: [
                            DataCell(
                              Tooltip(
                                message: soldProducts[i].productName,
                                child: Row(
                                  children: [
                                    if (soldProducts[i].isPaid)
                                      Icon(
                                        Icons.circle,
                                        size: 10,
                                        color: Colors.green,
                                      ),
                                    SizedBox(width: 6),
                                    Text(
                                      soldProducts[i].productName,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            DataCell(Text(soldProducts[i].qty.toString())),
                            DataCell(
                              Text(soldProducts[i].incentiveAmt.toString()),
                            ),
                            DataCell(
                              Text(
                                DateFormat(
                                  'dd-MM-yy',
                                ).format(soldProducts[i].soldDate),
                              ),
                            ),
                            DataCell(
                              PopupMenuButton(
                                itemBuilder:
                                    (context) => [
                                      PopupMenuItem(
                                        child: Text(
                                          soldProducts[i].isPaid
                                              ? 'Mark Unpaid'
                                              : 'Mark Paid',
                                        ),
                                        onTap: () async {
                                          _userViewModel.markPaid(
                                            soldProducts,
                                            i,
                                          );
                                          await _userViewModel
                                              .updateSoldProduct(
                                                widget.user.uid,
                                                soldProducts[i].id!,
                                                !soldProducts[i].isPaid,
                                              );

                                          setState(() {
                                            // soldProducts[i].isPaid =
                                            //     soldProducts[i].isPaid;

                                            widget.refresh();
                                          });
                                        },
                                      ),
                                    ],
                              ),

                              // InkWell(onTap: () {}, child: Icon(Icons.more_vert)),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
