import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/team%20assignment/promoters.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_container.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_text_field.dart';

class TeamManagers extends StatelessWidget {
  const TeamManagers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Team Managers')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          spacing: 12,
          children: [
            Text('Handle Team managers'),
            Column(
              spacing: 24,

              children: [
                MyTextField(placeholder: 'Search'),
                MyContainer(
                  padding: 16,
                  child: Column(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'John Doe',
                        style: myFont.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'ACTIVE AGENTS',
                            style: myFont.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            '12',
                            style: myFont.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            textStyle: myFont.copyWith(
                              inherit: true,
                              fontWeight: FontWeight.w600,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          onPressed:
                              () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Promoters(),
                                ),
                              ),
                          label: Text('Manage Team'),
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
    );
  }
}
