import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';
import 'package:isd_application/features%20new/bills/domain/enums/incentive_type.dart';
import 'package:isd_application/features%20new/bills/presentation/cubit/upload_bill_cubit.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/invoice_pick_widget.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/sold_product_container.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/widgets/spot_choice_container.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/category_bloc.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/dashed_widget.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_date_field.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class NewBillScreen extends StatefulWidget {
  const NewBillScreen({super.key});

  @override
  State<NewBillScreen> createState() => _NewBillScreenState();
}

class _NewBillScreenState extends State<NewBillScreen> {
  TextEditingController spotNameController = TextEditingController();
  TextEditingController invoiceIdController = TextEditingController();

  late DateTime soldDate;
  late XFile invoiceFile;
  bool forSpot = false;
  final ValueNotifier<List<SoldProduct>> soldProductsNofifier = ValueNotifier([
   
  ]);

  MyUser? myUser;
  @override
  void initState() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthSuccess) {
      myUser = authState.myUser;
    }
    soldProductsNofifier.value.add(
      SoldProduct(
        productName: '',
        incentiveAmt: 0,
        categoryName: '',
        qty: 0,
        value: 0,
        incentiveType: IncentiveType.defaultAmt,
      ),
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Bill')),
      body: BlocProvider.value(
        value:
            sl<CategoryBloc>()
              ..add(FetchCategoryEvent(incentiveId: myUser!.incentiveId!)),
        child: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, categoryState) {
            switch (categoryState) {
              case CategoryInitial():
                return Text('Not fetched');
              case CategoryLoading():
                return Center(child: CircularProgressIndicator());
              case CategoryLoaded(:var categories):
                return BlocProvider(
                  create: (context) => sl<UploadBillCubit>(),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        spacing: 24,
                        children: [
                          SpotChoiceContainer(
                            controller: spotNameController,
                            onSelected: (value) {
                              forSpot = value;
                            },
                          ),
                          MyContainer(
                            child: Column(
                              spacing: 24,
                              children: [
                                MyTextField(
                                  controller: invoiceIdController,
                                  label: 'Invoice ID',
                                  placeholder: 'e.g. INV-585-HIJ',
                                ),
                                MyDateField(
                                  label: 'Bill Date',
                                  placeholder: 'dd-MM-yyyy',
                                  onSelected: (date) {
                                    soldDate = date;
                                  },
                                ),
                              ],
                            ),
                          ),
                          ValueListenableBuilder(
                            valueListenable: soldProductsNofifier,
                            builder: (context, value, child) {
                              return Column(
                                spacing: 8,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Products',
                                        style: myFont.copyWith(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          color: Color(0xffD6E0F1),
                                        ),
                                        child: Text(
                                          '${value.length} Items Added',
                                          style: myFont.copyWith(fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                  for (
                                    int index = 0;
                                    index < value.length;
                                    index++
                                  )
                                    SoldProductContainer(
                                      initialProduct: value[index],
                                      key: ValueKey(value[index].id),
                                      index: value.length == 1 ? null : index,
                                      incentiveId: myUser!.incentiveId!,
                                      categories: categories,
                                      onChanged: (soldProduct) {
                                        soldProductsNofifier.value[index] =
                                            soldProduct;
                                      },
                                      onDelete: (index) {
                                        soldProductsNofifier.value.removeAt(
                                          index,
                                        );
                                        soldProductsNofifier.value = [
                                          ...soldProductsNofifier.value,
                                        ];
                                      },
                                    ),
                                ],
                              );
                            },
                          ),

                          DashedWidget(
                            borderRadius: 4,
                            child: SizedBox(
                              width: double.infinity,
                              child: TextButton.icon(
                                onPressed: () {
                                  soldProductsNofifier.value = [
                                    ...soldProductsNofifier.value,
                                    SoldProduct(
                                      productName: '',
                                      incentiveAmt: 0,
                                      categoryName: '',
                                      qty: 0,
                                      value: 0,
                                      incentiveType: IncentiveType.defaultAmt,
                                    ),
                                  ];
                                },
                                label: Text('Add another product'),
                                icon: Icon(Icons.add_circle_outline),
                              ),
                            ),
                          ),
                          InvoicePickWidget(
                            onDone: (file) {
                              invoiceFile = file!;
                            },
                          ),
                          BlocProvider(
                            create: (context) => sl<UploadBillCubit>(),
                            child: BlocBuilder<
                              UploadBillCubit,
                              UploadBillState
                            >(
                              builder: (context, state) {
                                return Column(
                                  children: [
                                    if (state is UploadingBill)
                                      Row(
                                        spacing: 6,
                                        children: [
                                          Expanded(
                                            child: LinearProgressIndicator(
                                              value: state.progress,
                                            ),
                                          ),
                                          Text(
                                            '${(state.progress * 100).toStringAsFixed(1)}%',
                                          ),
                                        ],
                                      ),
                                    SizedBox(height: 24),
                                    state is UploadingBill
                                        ? CircularProgressIndicator()
                                        : SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              padding: EdgeInsets.symmetric(
                                                vertical: 16,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              backgroundColor:
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.primary,
                                              foregroundColor: Colors.white,
                                            ),
                                            onPressed: () {
                                              final bill = Bill(
                                                invoiceId:
                                                    invoiceIdController.text
                                                        .trim(),
                                                soldDate: soldDate,
                                                soldProducts:
                                                    soldProductsNofifier.value,
                                                fileName: invoiceFile.name,
                                                forSpot: forSpot,
                                                spotName:
                                                    spotNameController.text
                                                        .trim(),
                                              );
                                              context
                                                  .read<UploadBillCubit>()
                                                  .uploadBill(
                                                    myUser!.uid,
                                                    File(invoiceFile.path),
                                                    bill,
                                                    // (p) {
                                                    //   print(p);
                                                    //   progress = p;
                                                    // },
                                                  );
                                            },
                                            label: Text('Save Bill'),
                                            icon: Icon(Icons.check_circle),
                                          ),
                                        ),
                                  ],
                                );
                              },
                            ),
                          ),

                          SizedBox(height: 75),
                        ],
                      ),
                    ),
                  ),
                );

              case CategoryError(:var error):
                return Text(error!);
            }
          },
        ),
      ),
    );
  }
}
