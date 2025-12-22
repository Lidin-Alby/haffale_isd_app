import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/category_and_products/presentation/catergory_and_products_page.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/features/incentive/presentation/widgets/new_incentive_sheet.dart';
import 'package:isd_application/models/incentive.dart';

class IncentivesPage extends StatelessWidget {
  const IncentivesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Incentives'),
        forceMaterialTransparency: true,
        actions: [
          BlocConsumer<IncentiveBloc, IncentiveState>(
            listener: (context, state) {
              if (state.deleted) {
                Navigator.pop(context);
              }
            },
            builder: (context, state) {
              if (state.loaded) {
                return actionButtons(context, state);
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<IncentiveBloc, IncentiveState>(
        builder: (context, state) {
          IncentiveBloc incentiveBloc = context.read<IncentiveBloc>();
          if (state.error != null) {
            return Center(child: Text(state.error.toString()));
          }
          if (state.loaded) {
            List<Incentive> incentives = state.incentives;
            String? selectedIncentive = state.selectedIncentive;
            return PopScope(
              canPop: selectedIncentive == null,
              onPopInvokedWithResult: (didPop, result) {
                if (selectedIncentive != null) {
                  incentiveBloc.add(SelectIncentiveEvent(null));
                }
              },
              child: ListView.builder(
                // separatorBuilder: (context, index) => Divider(height: 0),
                itemCount: incentives.length,
                itemBuilder: (context, index) {
                  Incentive incentive = incentives[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    child: InkWell(
                      onLongPress: () {
                        incentiveBloc.add(
                          SelectIncentiveEvent(incentive.incentiveTitle),
                        );
                      },
                      onTap: () {
                        if (selectedIncentive != null) {
                          incentiveBloc.add(SelectIncentiveEvent(null));
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => CatergoryAndProductsPage(
                                    incentive: incentive,
                                  ),
                            ),
                          );
                        }
                      },

                      child: Ink(
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            if (selectedIncentive == incentive.incentiveTitle)
                              Icon(Icons.check_circle),
                            SizedBox(width: 5),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  incentives[index].incentiveTitle,
                                  style: TextStyle(fontSize: 16),
                                ),
                                if (incentive.description.isNotEmpty)
                                  Text(
                                    incentive.description,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget actionButtons(BuildContext context, IncentiveState state) {
    String? incentiveTitle = state.selectedIncentive;

    return Row(
      children: [
        if (state.selectedIncentive != null)
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder:
                    (context) => BlocBuilder<IncentiveBloc, IncentiveState>(
                      builder: (context, state) {
                        return AlertDialog(
                          title: Text('Delete Permanently'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Incentive and all its data will be deleted.',
                              ),
                              if (state.deleteError != null)
                                Text(state.deleteError!),
                            ],
                          ),
                          actions:
                              state.deleting
                                  ? [CircularProgressIndicator()]
                                  : [
                                    OutlinedButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Cancel'),
                                    ),
                                    FilledButton(
                                      onPressed: () {
                                        context.read<IncentiveBloc>().add(
                                          OnDeleteIncentiveEvent(
                                            incentiveTitle!,
                                          ),
                                        );
                                      },
                                      child: Text('Delete'),
                                    ),
                                  ],
                        );
                      },
                    ),
              );
            },
            icon: Icon(Icons.delete),
          ),
        IconButton(
          onPressed: () {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              builder: (context) => NewIncentiveSheet(),
            );
          },
          icon: Icon(
            state.selectedIncentive == null
                ? Icons.add_rounded
                : Icons.control_point_duplicate_rounded,
          ),
        ),
      ],
    );
  }
}
