import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/presentation/cubit/delete_bill_cubit.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/utils/bill_status_colors.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/invoice_preview_widget.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_with_four.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/row_with_two.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/dashed_widget.dart';

class BillDetailsScreen extends StatefulWidget {
  const BillDetailsScreen({super.key, required this.bill});
  final Bill bill;

  @override
  State<BillDetailsScreen> createState() => _BillDetailsScreenState();
}

class _BillDetailsScreenState extends State<BillDetailsScreen> {
  late Bill bill;
  late AuthBloc authBloc;
  MyUser? myUser;
  @override
  void initState() {
    bill = widget.bill;
    authBloc = context.read<AuthBloc>();
    myUser = (authBloc.state as AuthSuccess).myUser;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var (fore, back) = BillStatusColors.getColor(bill.billStatus, bill.isPaid);
    return Scaffold(
      appBar: AppBar(title: Text('Bill Details')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            spacing: 24,
            children: [
              if (bill.remarks != null || bill.remarks == '')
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
                      Icon(
                        Icons.error_outline_rounded,
                        color: Color(0xffBA1A1A),
                      ),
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
              if (bill.forSpot)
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
                            'Submitted for: ${bill.spotName}',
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
                                  myUser!.shopName,
                                  style: myFont.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text('${myUser!.city}, ${myUser!.district}'),
                              ],
                            ),
                            SizedBox(height: 12),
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
                                bill.isPaid
                                    ? 'PAID'
                                    : bill.billStatus.name.toUpperCase(),
                                style: myFont.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: fore,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Submitted on: ${DateFormat('dd-MM-yyyy').format(bill.uploadDate!)}',
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Divider(),
                    SizedBox(height: 16),
                    Column(
                      spacing: 8,
                      children: [
                        // RowWithTwo(title: 'Submited on', value: '26/10/2026'),
                        RowWithTwo(
                          title: 'Date',
                          value: DateFormat('dd-MM-yyyy').format(bill.soldDate),
                        ),
                        RowWithTwo(title: 'Invoice Id', value: bill.invoiceId),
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
                        for (var soldProduct in bill.soldProducts)
                          RowWithFour(
                            product: soldProduct.productName,
                            value: soldProduct.value,
                            qty: soldProduct.qty,
                            amount: soldProduct.incentiveAmt,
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
                          bill.totalBillIncentive.toString(),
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
              InvoicePreviewWidget(invoiceUrl: bill.invoiceUrl!),
              if (bill.isPaid)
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
                      RowWithTwo(
                        title: 'TRANSACTION ID',
                        value: bill.transactionId.toString(),
                      ),
                      RowWithTwo(title: 'PAYMENT STATUS', value: 'Deposited'),
                    ],
                  ),
                ),
              if (!bill.isPaid)
                BlocProvider(
                  create: (context) => sl<DeleteBillCubit>(),
                  child: BlocConsumer<DeleteBillCubit, DeleteBillState>(
                    listener: (context, state) {
                      if (state is DeleteBillSuccess) {
                        Navigator.pop(context);
                      }
                      if (state is DeleteBillError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.error.toString())),
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is DeleteBillProcessing) {
                        return CircularProgressIndicator();
                      }
                      return SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(4),
                            ),
                            side: BorderSide(color: Color(0xffBA1A1A)),
                            foregroundColor: Color(0xffBA1A1A),
                          ),
                          onPressed: () {
                            context.read<DeleteBillCubit>().onDelete(
                              myUser!.uid,
                              bill.invoiceId,
                              bill.soldDate,
                            );
                          },
                          icon: Icon(Icons.delete_outlined),
                          label: Text('Delete Bill'),
                        ),
                      );
                    },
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
