import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/user_management/presentation/bloc/user_management_bloc.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class AllUsersScreen extends StatefulWidget {
  const AllUsersScreen({super.key});

  @override
  State<AllUsersScreen> createState() => _AllUsersScreenState();
}

class _AllUsersScreenState extends State<AllUsersScreen> {
  ValueNotifier<String> searchQueryNotifier = ValueNotifier('');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Users')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocProvider(
          create:
              (context) => sl<UserManagementBloc>()..add(FetchAllUsersEvent()),
          child: BlocBuilder<UserManagementBloc, UserManagementState>(
            builder: (context, state) {
              switch (state) {
                case UserManagementInitial():
                  return Center(child: CircularProgressIndicator());

                case UserManagementLoading():
                  return Center(child: CircularProgressIndicator());
                case UserManagementLoaded(:var myUsers, :var uid):
                  return Column(
                    children: [
                      MyTextField(
                        placeholder: 'Search',
                        onChanged: (value) {
                          searchQueryNotifier.value = value;
                        },
                      ),
                      SizedBox(height: 24),
                      Expanded(
                        child: ValueListenableBuilder(
                          valueListenable: searchQueryNotifier,
                          builder: (context, value, child) {
                            final filtered =
                                myUsers
                                    .where(
                                      (element) => element.lowerCaseName!
                                          .contains(value),
                                    )
                                    .toList();
                            if (filtered.isEmpty) {
                              return Center(child: Text('No user found'));
                            }
                            return ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                MyUser myUser = filtered[index];
                                return Padding(
                                  key: ValueKey(myUser.uid),
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: MyContainer(
                                    child: Row(
                                      children: [
                                        Column(
                                          spacing: 6,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              myUser.fullName,
                                              style: myFont.copyWith(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                              ),
                                            ),
                                            Text(myUser.email),
                                          ],
                                        ),
                                        Spacer(),
                                        DropdownButton(
                                          value: myUser.role,
                                          items:
                                              Role.values
                                                  .map(
                                                    (e) => DropdownMenuItem(
                                                      value: e,
                                                      child: Text(e.name),
                                                    ),
                                                  )
                                                  .toList(),
                                          onChanged:
                                              uid == myUser.uid
                                                  ? null
                                                  : (value) {
                                                    context
                                                        .read<
                                                          UserManagementBloc
                                                        >()
                                                        .add(
                                                          UpdateRoleEvent(
                                                            name:
                                                                myUser.fullName,
                                                            oldRole:
                                                                myUser.role!,
                                                            uid: myUser.uid,
                                                            updateRole:
                                                                value as Role,
                                                            teamId:
                                                                myUser.teamId
                                                                    .toString(),
                                                          ),
                                                        );
                                                  },
                                        ),
                                        // Checkbox(value: true, onChanged: (value) {}),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  );
                case UserManagementError(:var error):
                  return Center(child: Text(error));
              }
            },
          ),
        ),
      ),
    );
  }
}
