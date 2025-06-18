import 'package:flutter/material.dart';

class IncentivesScreen extends StatefulWidget {
  const IncentivesScreen({super.key});

  @override
  State<IncentivesScreen> createState() => _IncentivesScreenState();
}

class _IncentivesScreenState extends State<IncentivesScreen> {
  ValueNotifier<bool> edit = ValueNotifier(false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Incentives'),
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                height: 35,
                width: 72,
                child: FilledButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.add),
                  label: Text('Add'),
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 0),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),
            ValueListenableBuilder(
              valueListenable: edit,
              builder: (context, value, child) {
                var incentive = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Category 1',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (!value)
                          SizedBox(
                            height: 35,
                            width: 35,
                            child: IconButton.outlined(
                              onPressed: () {
                                edit.value = !edit.value;
                              },
                              icon: Icon(Icons.edit_outlined),
                              style: IconButton.styleFrom(
                                padding: EdgeInsets.all(5),
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 6,
                            children: [
                              Text('Gas Stove:'),

                              value
                                  ? SizedBox(
                                    height: 29,
                                    width: 75,
                                    child: TextField(
                                      style: TextStyle(fontSize: 14),
                                      decoration: InputDecoration(
                                        isDense: true,
                                      ),
                                    ),
                                  )
                                  : Text('2000'),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 6,
                            children: [
                              Text('Fridge:'),
                              value
                                  ? SizedBox(
                                    height: 29,
                                    width: 75,
                                    child: TextField(
                                      style: TextStyle(fontSize: 14),
                                      decoration: InputDecoration(
                                        isDense: true,
                                      ),
                                    ),
                                  )
                                  : Text('200'),
                            ],
                          ),
                          if (value)
                            TextButton(
                              onPressed:
                                  () => showDialog(
                                    context: context,
                                    builder:
                                        (context) => AlertDialog(
                                          title: Text('Add Item'),
                                          content: Text('data'),
                                        ),
                                  ),
                              child: Icon(Icons.add),
                            ),
                          SizedBox(height: 6),
                        ],
                      ),
                    ),
                    AnimatedSize(
                      duration: Duration(milliseconds: 300),
                      // curve: Curves.easeInOut,
                      child: Column(
                        children: [
                          if (value) SizedBox(height: 20),
                          if (value)
                            Row(
                              spacing: 6,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(
                                  height: 35,
                                  width: 72,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      edit.value = !value;
                                    },

                                    style: FilledButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 0,
                                      ),
                                    ),
                                    child: Text('Cancel'),
                                  ),
                                ),
                                SizedBox(
                                  height: 35,
                                  width: 72,
                                  child: FilledButton(
                                    onPressed: () {},

                                    style: FilledButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 0,
                                      ),
                                    ),
                                    child: Text('Save'),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                );
                return AnimatedSize(
                  duration: Duration(milliseconds: 300),
                  child: AnimatedContainer(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    duration: Duration(milliseconds: 300),

                    child: Material(
                      borderRadius: value ? BorderRadius.circular(12) : null,
                      color:
                          value
                              ? Theme.of(context).colorScheme.secondary
                              : null,
                      elevation: value ? 4 : 0,
                      shape:
                          value
                              ? null
                              : RoundedRectangleBorder(
                                side: BorderSide(),
                                borderRadius: BorderRadius.circular(12),
                              ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: incentive,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
