import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/incentive_bloc.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/incentive_card.dart';
import 'package:isd_application/features%20new/incentives/presentation/screens/widgets/new_incentive_dialog.dart';
import 'package:isd_application/shared/widgets/my_button.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class IncentivesScreen extends StatefulWidget {
  const IncentivesScreen({super.key});

  @override
  State<IncentivesScreen> createState() => _IncentivesScreenState();
}

class _IncentivesScreenState extends State<IncentivesScreen> {
  ValueNotifier<String> searchQueryNotifier = ValueNotifier('');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Incentives')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Text(
            //   'Incentive Types',
            //   style: myFont.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            // ),
            // Text('Manage incentive structures and products'),
            // SizedBox(height: 24),
            Expanded(
              child: Column(
                spacing: 16,
                children: [
                  MyTextField(
                    placeholder: 'Search',
                    icon: Icon(Icons.search),
                    onChanged: (value) {
                      searchQueryNotifier.value = value;
                    },
                  ),
                  MyButton(
                    label: 'New Incentive',
                    onPressed:
                        () => showModalBottomSheet(
                          enableDrag: true,
                          showDragHandle: true,
                          context: context,
                          builder: (context) => NewIncentiveDialog(),
                        ),
                    icon: Icon(Icons.add_circle_outline),
                  ),
                  Expanded(
                    child: BlocProvider.value(
                      value: sl<IncentiveBloc>()..add(FetchIncentivesEvent()),
                      child: BlocBuilder<IncentiveBloc, IncentiveState>(
                        builder: (context, state) {
                          switch (state) {
                            case IncentiveInitial():
                              return Center(child: Text('Not Fetched'));
                            case IncentiveLoading():
                              return Center(child: CircularProgressIndicator());

                            case IncentiveLoaded(:var incentives):
                              return ValueListenableBuilder(
                                valueListenable: searchQueryNotifier,
                                builder: (context, value, child) {
                                  final filtered =
                                      incentives
                                          .where(
                                            (element) => element.name
                                                .toLowerCase()
                                                .contains(value),
                                          )
                                          .toList();
                                  if (filtered.isEmpty) {
                                    return Center(
                                      child: Text('No incentives found'),
                                    );
                                  }
                                  return ListView.builder(
                                    itemCount: filtered.length,
                                    itemBuilder: (context, index) {
                                      final incentive = filtered[index];
                                      return Padding(
                                        key: ValueKey(incentive.id),
                                        padding: const EdgeInsets.only(
                                          bottom: 16.0,
                                        ),
                                        child: IncentiveCard(
                                          incentive: incentive,
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            case IncentiveError(:var error):
                              return Center(child: Text(error!));
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// a backup container 

// Material(
//                   color: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadiusGeometry.circular(8),
//                     side: BorderSide(
//                       color: Theme.of(context).colorScheme.secondary,
//                     ),
//                   ),
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(8),
//                     onTap:
//                         () => Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => CategoriesScreen(),
//                           ),
//                         ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             spacing: 8,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Oxygen',
//                                 style: myFont.copyWith(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               FilledButton(
//                                 style: FilledButton.styleFrom(
//                                   tapTargetSize:
//                                       MaterialTapTargetSize.shrinkWrap,
//                                   visualDensity: VisualDensity(
//                                     vertical: -4,
//                                     // horizontal: 0,
//                                   ),
//                                   padding: EdgeInsets.symmetric(horizontal: 16),
//                                   textStyle: myFont.copyWith(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w600,
//                                     inherit: true,
//                                   ),
//                                 ),
//                                 onPressed: () {},
//                                 child: Text('Manage'),
//                               ),

//                               // Padding(
//                               //   padding: const EdgeInsets.symmetric(vertical: 16.0),
//                               //   child: Divider(),
//                               // ),
//                             ],
//                           ),
//                           Container(
//                             padding: EdgeInsets.all(8),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(6),
//                               color: Color(0xffDBE1FF),
//                             ),
//                             child: Column(
//                               children: [
//                                 Text(
//                                   '12',
//                                   style: myFont.copyWith(
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w700,
//                                     color:
//                                         Theme.of(context).colorScheme.primary,
//                                   ),
//                                 ),
//                                 Text(
//                                   'Categories',
//                                   style: myFont.copyWith(
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
