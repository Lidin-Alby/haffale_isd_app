import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';
import 'package:isd_application/features%20new/bills/presentation/bloc/bill_bloc.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/if_paid_container.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/if_spot_container.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/invoice_info_widget.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/invoice_preview_widget.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/product_breakdown_widget.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/bloc/manager_dashboard_bloc.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_container.dart';

class BillDetailsScreenManager extends StatefulWidget {
  const BillDetailsScreenManager({
    super.key,
    required this.invoiceId,
    required this.promoter,
  });
  final String invoiceId;
  final MyUser promoter;

  @override
  State<BillDetailsScreenManager> createState() =>
      _BillDetailsScreenManagerState();
}

class _BillDetailsScreenManagerState extends State<BillDetailsScreenManager> {
  ValueNotifier<bool> viewMoreNotifier = ValueNotifier(false);
  final _formkey = GlobalKey<FormState>();
  late MyUser promoter;
  final TextEditingController _remarksController = TextEditingController();

  @override
  void initState() {
    promoter = widget.promoter;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bill Details')),
      body: SingleChildScrollView(
        child: BlocBuilder<BillBloc, BillState>(
          bloc: sl<BillBloc>(),
          builder: (context, state) {
            if (state is! BillsLoaded) {
              return Center(child: CircularProgressIndicator());
            }
            final bill = state.bills.firstWhere(
              (b) => b.invoiceId == widget.invoiceId,
            );
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 24,
                children: [
                  ValueListenableBuilder(
                    valueListenable: viewMoreNotifier,
                    builder: (context, value, child) {
                      return MyContainer(
                        padding: 0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                viewMoreNotifier.value = !value;
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          promoter.fullName,
                                          style: myFont.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          promoter.employeeId,
                                          style: myFont.copyWith(fontSize: 12),
                                        ),
                                      ],
                                    ),

                                    AnimatedRotation(
                                      turns: value ? .5 : 0,
                                      duration: Duration(milliseconds: 300),
                                      child: Icon(Icons.keyboard_arrow_down),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (value) Divider(),
                            AnimatedSize(
                              duration: Duration(milliseconds: 300),
                              child:
                                  !value
                                      ? SizedBox.shrink()
                                      : Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Column(
                                          spacing: 16,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    spacing: 2,

                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'EMAIL',
                                                        style: myFont.copyWith(
                                                          color: Color(
                                                            0xff747685,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SelectableText(
                                                        promoter.email,
                                                        style: myFont.copyWith(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    spacing: 2,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'PHONE',
                                                        style: myFont.copyWith(
                                                          color: Color(
                                                            0xff747685,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SelectableText(
                                                        promoter.phoneNo,
                                                        style: myFont.copyWith(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    spacing: 2,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'BANK NAME',
                                                        style: myFont.copyWith(
                                                          color: Color(
                                                            0xff747685,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SelectableText(
                                                        promoter.bankName,
                                                        style: myFont.copyWith(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    spacing: 2,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'IFSC',
                                                        style: myFont.copyWith(
                                                          color: Color(
                                                            0xff747685,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SelectableText(
                                                        promoter.ifsc,
                                                        style: myFont.copyWith(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    spacing: 2,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'ACCOUNT NO.',
                                                        style: myFont.copyWith(
                                                          color: Color(
                                                            0xff747685,
                                                          ),
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SelectableText(
                                                        promoter.accountNo,
                                                        style: myFont.copyWith(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.bold,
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
                      );
                    },
                  ),
                  if (bill.forSpot) IfSpotContainer(spotName: bill.spotName!),

                  Column(
                    spacing: 8,
                    children: [
                      MyContainer(
                        padding: 16,
                        child: Column(
                          children: [
                            Text(
                              promoter.shopName,
                              style: myFont.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${promoter.city}, ${promoter.district}, ${promoter.state}',
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: InvoiceInfoWidget(
                                    label: 'INVOICE ID',
                                    value: bill.invoiceId,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: InvoiceInfoWidget(
                                      label: 'TOTAL VALUE',
                                      value: bill.totalSaleValue.toString(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),

                            Row(
                              children: [
                                Expanded(
                                  child: InvoiceInfoWidget(
                                    label: 'SOLD DATE',
                                    value: DateFormat(
                                      'dd-MM-yyyy',
                                    ).format(bill.soldDate),
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: InvoiceInfoWidget(
                                      label: 'UPLOAD DATE',
                                      value: DateFormat(
                                        'dd-MM-yyyy',
                                      ).format(bill.uploadDate!),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      MyContainer(
                        padding: 0,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Product Breakdown',
                                    style: myFont.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xffD3E5F5),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      '${bill.soldProducts.length} items',
                                      style: myFont.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            for (final soldProduct in bill.soldProducts)
                              Column(
                                children: [
                                  Divider(),
                                  ProductBreakdownWidget(
                                    soldProduct: soldProduct,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  InvoicePreviewWidget(invoiceUrl: bill.invoiceUrl!),
                  Card(
                    color: Theme.of(context).colorScheme.primary,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Row(
                            spacing: 12,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(),
                                child: Icon(
                                  Icons.payments_outlined,
                                  color: Color(0xffD3E5F5),
                                  size: 32,
                                ),
                              ),
                              Text(
                                'Total Incentive',
                                style: myFont.copyWith(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '₹${bill.totalBillIncentive}',
                            style: myFont.copyWith(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (bill.billStatus == BillStatus.pending)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(
                          'Remarks (Required for rejection)',
                          style: myFont.copyWith(fontWeight: FontWeight.w600),
                        ),
                        Form(
                          key: _formkey,
                          child: TextFormField(
                            controller: _remarksController,
                            validator: (value) {
                              if (value!.trim().isEmpty) {
                                return 'This field is required.';
                              }
                              return '';
                            },
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintStyle: myFont.copyWith(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                              hintText: 'Provide context for rejection',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  if (bill.billStatus == BillStatus.paid)
                    IfPaidContainer(
                      transactionId: bill.transactionId.toString(),
                    ),
                  Column(
                    spacing: 8,
                    children: [
                      if (bill.billStatus == BillStatus.approved ||
                          bill.billStatus == BillStatus.rejected)
                        _buildButton(
                          color: Color.fromARGB(255, 66, 66, 66),
                          label: 'Revoke Submission',
                          icon: Icon(Icons.replay),
                          onPressed: () {
                            sl<BillBloc>().add(
                              UpdateBillStatusEvent(
                                invoiceId: bill.invoiceId,
                                newStatus: BillStatus.pending,
                                uid: promoter.uid,
                              ),
                            );
                          },
                        ),
                      if (bill.billStatus == BillStatus.pending)
                        _buildButton(
                          color: Color(0xffBA1A1A),
                          label: 'Reject Submission',
                          icon: Icon(Icons.close),
                          onPressed: () {
                            if (!_formkey.currentState!.validate()) {
                              return;
                            }
                            sl<BillBloc>().add(
                              UpdateBillStatusEvent(
                                invoiceId: bill.invoiceId,
                                newStatus: BillStatus.rejected,
                                uid: promoter.uid,
                              ),
                            );
                          },
                        ),
                      if (bill.billStatus == BillStatus.pending)
                        _buildButton(
                          color: Color.fromARGB(255, 4, 153, 66),
                          label: 'Approve',
                          icon: Icon(Icons.check),
                          onPressed: () {
                            sl<BillBloc>().add(
                              UpdateBillStatusEvent(
                                invoiceId: bill.invoiceId,
                                newStatus: BillStatus.approved,
                                uid: promoter.uid,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                  SizedBox(height: 100),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  SizedBox _buildButton({
    required String label,
    required Icon icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(4),
          ),
          side: BorderSide(color: color),
          foregroundColor: color,
        ),
        onPressed: () {
          onPressed();
          final authState = context.read<AuthBloc>().state;
          final myUser = (authState as AuthSuccess).myUser;
          sl<ManagerDashboardBloc>().add(
            FetchManagerDashboardEvent(myUser.teamId!),
          );
        },

        icon: icon,
        label: Text(label),
      ),
    );
  }
}
