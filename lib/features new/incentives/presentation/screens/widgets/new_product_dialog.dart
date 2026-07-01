import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/add_product_cubit.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/product_card.dart';

class NewProductDialog extends StatelessWidget {
  const NewProductDialog({
    super.key,
    required this.incentiveId,
    required this.categoryId,
  });
  final String incentiveId;
  final String categoryId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 50,
      ),
      child: BlocProvider(
        create: (context) => sl<AddProductCubit>(),

        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'New Product',
                style: myFont.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              ProductCard(categoryId: categoryId, incentiveId: incentiveId),

              BlocBuilder<AddProductCubit, AddProductState>(
                builder: (context, state) {
                  if (state is AddProductError) {
                    return Text(
                      state.error!,
                      style: myFont.copyWith(color: Colors.red),
                    );
                  }
                  return SizedBox();
                },
              ),
              // SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
