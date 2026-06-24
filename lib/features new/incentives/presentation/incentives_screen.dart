import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/incentives/presentation/categories_screen.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_text_field.dart';

class IncentivesScreen extends StatelessWidget {
  const IncentivesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Incentives')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'Incentive Types',
              style: myFont.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            Text('Manage incentive structures and products'),
            SizedBox(height: 24),
            Column(
              spacing: 16,
              children: [
                MyTextField(placeholder: 'Search', icon: Icon(Icons.search)),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      textStyle: myFont.copyWith(
                        inherit: true,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () {},
                    label: Text('Create new incentive'),
                    icon: Icon(Icons.add_circle_outline),
                  ),
                ),
                Material(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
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
                                'Oxygen',
                                style: myFont.copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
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
                                onPressed: () {},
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
                                '12',
                                style: myFont.copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              Text(
                                'Categories',
                                style: myFont.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategoriesScreen(),
                          ),
                        ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Oxygen',
                                style: myFont.copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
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
                                onPressed: () {},
                                child: Text('Manage'),
                              ),

                              // Padding(
                              //   padding: const EdgeInsets.symmetric(vertical: 16.0),
                              //   child: Divider(),
                              // ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: Color(0xffDBE1FF),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '12',
                                  style: myFont.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                Text(
                                  'Categories',
                                  style: myFont.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
