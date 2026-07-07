import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/incentives/domain/entities/incentive.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/categories_screen.dart';

class IncentiveCard extends StatelessWidget {
  const IncentiveCard({super.key, required this.incentive});
  final Incentive incentive;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(8),
        side: BorderSide(color: Theme.of(context).colorScheme.secondary),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    incentive.name,
                    style: myFont.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity(
                        vertical: -4,
                        // horizontal: 0,
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      textStyle: myFont.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        inherit: true,
                      ),
                    ),
                    onPressed:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoriesScreen(
                                  incentiveId: incentive.id,
                                  incentiveName: incentive.name,
                                ),
                          ),
                        ),
                    child: Text('Manage'),
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.symmetric(vertical: 16.0),
                  //   child: Divider(),
                  // ),
                ],
              ),
              Column(
                children: [
                  Text(
                    incentive.categoryCount.toString(),
                    style: myFont.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Text(
                    'Categories',
                    style: myFont.copyWith(fontWeight: FontWeight.w500),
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
