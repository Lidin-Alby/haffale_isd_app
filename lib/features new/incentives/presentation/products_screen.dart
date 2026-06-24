import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_container.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_text_field.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category > Products',
              style: myFont.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            Text('Manage incentive structures and products'),
            SizedBox(height: 24),
            Column(
              spacing: 24,

              children: [
                MyTextField(
                  placeholder: 'Search Products',
                  icon: Icon(Icons.search),
                ),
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
                    label: Text('Add new product'),
                    icon: Icon(Icons.add_circle_outline),
                  ),
                ),
                MyContainer(
                  padding: 16,
                  child: Column(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Model-WR-34',
                        style: myFont.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      Row(
                        spacing: 12,
                        children: [
                          Expanded(
                            child: MyTextField(
                              placeholder: '₹',
                              label: 'DEFAULT',
                            ),
                          ),
                          Expanded(
                            child: MyTextField(
                              placeholder: '₹',
                              label: 'AGING',
                            ),
                          ),
                          Expanded(
                            child: MyTextField(
                              placeholder: '₹',
                              label: 'COMBO',
                            ),
                          ),
                        ],
                      ),
                      SizedBox(),
                      // Divider(),
                      Row(
                        spacing: 12,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              minimumSize: Size.zero,
                              foregroundColor: Colors.red.shade900,
                              side: BorderSide(color: Colors.red.shade900),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(4),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                            onPressed: () {},
                            icon: Icon(Icons.delete_outline),
                            label: Text('Delete'),
                          ),

                          FilledButton.icon(
                            style: OutlinedButton.styleFrom(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              minimumSize: Size.zero,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(4),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                            onPressed: () {},
                            icon: Icon(Icons.save_outlined),
                            label: Text('Save'),
                          ),
                        ],
                      ),
                    ],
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
