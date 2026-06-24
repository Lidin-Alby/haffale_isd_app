import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_container.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_text_field.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/promoter_with_checkbox.dart';

class PromotersManagement extends StatelessWidget {
  const PromotersManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Promoters Management')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Assign incentives',
              style: myFont.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            Text('Assigning incentive category to promoters'),
            SizedBox(height: 24),
            Column(
              spacing: 24,
              children: [
                MyTextField(placeholder: 'Search Promoter'),
                PromoterWithCheckbox(),
              ],
            ),
          ],
        ),
      ),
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
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '2',
                    style: myFont.copyWith(color: Colors.white, fontSize: 12),
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  'Promoters selected',
                  style: myFont.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                TextButton(
                  style: FilledButton.styleFrom(
                    iconSize: 20,
                    textStyle: myFont.copyWith(fontSize: 14, inherit: true),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  // iconAlignment: IconAlignment.end,
                  onPressed: () {},
                  // icon: Icon(Icons.arrow_forward),
                  child: Text('Clear'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    iconSize: 20,
                    textStyle: myFont.copyWith(fontSize: 14, inherit: true),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  iconAlignment: IconAlignment.end,
                  onPressed:
                      () => showModalBottomSheet(
                        isScrollControlled: true,
                        enableDrag: true,
                        showDragHandle: true,
                        context: context,
                        builder:
                            (context) => Padding(
                              padding: const EdgeInsets.all(24),
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.8,
                                child: Column(
                                  // spacing: 16,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: 4,
                                          children: [
                                            Text(
                                              'Assign Incentive',
                                              style: myFont.copyWith(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w600,
                                                color:
                                                    Theme.of(
                                                      context,
                                                    ).colorScheme.primary,
                                              ),
                                            ),
                                            Text(
                                              '2 promoters are selected for assigning',
                                            ),
                                          ],
                                        ),
                                        IconButton(
                                          onPressed:
                                              () => Navigator.pop(context),
                                          icon: Icon(Icons.close),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 24),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: 10,
                                        itemBuilder:
                                            (context, index) => Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 12.0,
                                              ),
                                              child: MyContainer(
                                                padding: 0,
                                                child: RadioGroup(
                                                  onChanged: (value) {},
                                                  groupValue: 'g',
                                                  child: RadioListTile(
                                                    controlAffinity:
                                                        ListTileControlAffinity
                                                            .trailing,
                                                    title: Text(
                                                      'Incentive Name',
                                                      style: myFont.copyWith(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                    selected: true,
                                                    value: 'g',
                                                    onFocusChange: (value) {},
                                                  ),
                                                ),
                                              ),
                                            ),
                                      ),
                                    ),
                                    SizedBox(height: 24),
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton(
                                        onPressed: () {},
                                        child: Text('Confirm'),
                                      ),
                                    ),
                                    SizedBox(
                                      width: double.infinity,
                                      child: TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: Text('Cancel'),
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                  ],
                                ),
                              ),
                            ),
                      ),
                  icon: Icon(Icons.arrow_forward),
                  label: Text('Assign'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
