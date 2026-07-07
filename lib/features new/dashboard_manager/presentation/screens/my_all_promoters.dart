import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/cubit/my_all_promoters_cubit.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/screens/widgets/promoter_card.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class MyAllPromoters extends StatefulWidget {
  const MyAllPromoters({super.key, required this.teamId});
  final String teamId;

  @override
  State<MyAllPromoters> createState() => _MyAllPromotersState();
}

class _MyAllPromotersState extends State<MyAllPromoters> {
  ValueNotifier<String> searchNotifier = ValueNotifier('');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Promoters')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          children: [
            MyTextField(
              placeholder: 'Search',
              onChanged: (value) {
                searchNotifier.value = value;
              },
            ),
            BlocProvider.value(
              value: sl<MyAllPromotersCubit>()..fetchMyPromoters(widget.teamId),
              child: BlocBuilder<MyAllPromotersCubit, MyAllPromotersState>(
                builder: (context, state) {
                  switch (state) {
                    case MyAllPromotersInitial():
                      return Center(child: Text('Not fetched'));
                    case MyAllPromotersLoading():
                      return Center(child: CircularProgressIndicator());
                    case MyAllPromotersLoaded(:var myPromoters):
                      return ValueListenableBuilder(
                        valueListenable: searchNotifier,
                        builder: (context, value, child) {
                          final filtered =
                              myPromoters
                                  .where(
                                    (element) => element.myUser.lowerCaseName!
                                        .contains(value),
                                  )
                                  .toList();
                          if (filtered.isEmpty) {
                            return Center(child: Text('No user found'));
                          }

                          return Expanded(
                            child: ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final promoterSummary = filtered[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8.0,
                                  ),
                                  child: PromoterCard(
                                    key: ValueKey(promoterSummary.myUser.uid),
                                    promoterSummary: promoterSummary,
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      );

                    case MyAllPromotersError(:var error):
                      return Center(child: Text(error!));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
