import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/user_manager/bloc/user_manager_bloc.dart';
import 'package:isd_application/models/user.dart';

class EveryUsers extends StatelessWidget {
  const EveryUsers({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserManagerBloc()..add(GetEveryUserEvent()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocBuilder<UserManagerBloc, UserManagerState>(
          builder: (context, state) {
            if (state.loaded) {
              List<MyUser> everyUsers = state.everyUsers;
              return ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(title: Text(everyUsers[index].fullName));
                },
              );
            }
            if (state.loading) {
              return CircularProgressIndicator();
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
