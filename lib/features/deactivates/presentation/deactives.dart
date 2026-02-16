import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/dashboard/presentation/widgets/admin_dashboard_user_card.dart';
import 'package:isd_application/features/deactivates/bloc/deactive_bloc.dart';
import 'package:isd_application/models/user.dart';

class Deactives extends StatefulWidget {
  const Deactives({super.key});

  @override
  State<Deactives> createState() => _DeactivesState();
}

class _DeactivesState extends State<Deactives> {
  @override
  void initState() {
    context.read<DeactiveBloc>().add(FetchDeactiveUsersEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Deactives')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: BlocBuilder<DeactiveBloc, DeactiveState>(
          builder: (context, state) {
            if (state.loaded) {
              List<MyUser> myUsers = state.deactiveUsers;

              return myUsers.isEmpty
                  ? Center(child: Text('No deactive users'))
                  : ListView.builder(
                    itemCount: myUsers.length,
                    itemBuilder: (context, index) {
                      MyUser myUser = myUsers[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: AdminDashboardUserCard(user: myUser),
                              ),
                              SizedBox(
                                width: 50,
                                // height: 20,
                                child: Transform.scale(
                                  scale: 0.7,
                                  child: Switch(
                                    activeColor: Colors.green.shade700,
                                    value: myUser.role != 'out',
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    onChanged: (value) {
                                      context.read<DeactiveBloc>().add(
                                        ToggleUserActiveEvent(
                                          active: myUser.role != 'out',
                                          uid: myUser.uid,
                                        ),
                                      );
                                    },
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
            }
            if (state.loadError != null) {
              return Center(child: Text(state.loadError!));
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
