import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';
import 'package:isd_application/features%20new/incentive_assignment/presentation/screens/widgets/promoter_with_checkbox.dart';

class Promoters extends StatelessWidget {
  const Promoters({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              spreadRadius: 4,
              offset: const Offset(0, -8),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: FilledButton(onPressed: () {}, child: Text('Confirm Team')),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Team of John Doe',
                  style: myFont.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6),
                Text('Select promoters to add and remove'),
                SizedBox(height: 24),
                Column(
                  spacing: 24,
                  children: [
                    MyTextField(
                      placeholder: 'Search promoters',
                      icon: Icon(Icons.search),
                    ),
                    // for (int i = 0; i < 10; i++)
                    //  PromoterWithCheckbox(),
                  ],
                ),
                // SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
