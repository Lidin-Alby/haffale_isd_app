import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/domain/entities/sold_product.dart';
import 'package:isd_application/shared/widgets/dashed_widget.dart';

class ProductBreakdownWidget extends StatelessWidget {
  const ProductBreakdownWidget({super.key, required this.soldProduct});
  final SoldProduct soldProduct;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    soldProduct.productName,
                    style: myFont.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '₹${soldProduct.incentiveAmt}',
                    style: myFont.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Category: ${soldProduct.categoryName}',
                    style: myFont.copyWith(fontSize: 12),
                  ),
                  Text(
                    'Qty: ${soldProduct.qty}',
                    style: myFont.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ],
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: soldProduct.incentiveType.color,
            ),
            child: Row(
              spacing: 7,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(soldProduct.incentiveType.iconData, size: 20),
                Text(
                  '${soldProduct.incentiveType.label} Applied',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
          DashedWidget(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sub-total'),
              Text(
                '₹${soldProduct.incentiveAmt * soldProduct.qty}',
                style: myFont.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
