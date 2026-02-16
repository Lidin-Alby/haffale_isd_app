import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/features/auth/presentation/signup.dart';
import 'package:isd_application/features/dashboard/bloc/add_cubit.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/features/dashboard/model/filter.dart';
import 'package:isd_application/features/dashboard/presentation/widgets/admin_dashboard_user_card.dart';
import 'package:isd_application/features/dashboard/presentation/widgets/download_csv_dialog.dart';
import 'package:isd_application/features/deactivates/presentation/deactives.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/features/details/presentation/bill_details.dart';
import 'package:isd_application/features/details/presentation/user_details.dart';
import 'package:isd_application/features/incentive/presentation/incentives_page.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/user_info.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    context.read<AdminDashboardBloc>().add(FetchAllUsersEvent());

    _scrollController.addListener(() {
      final adminDashboardBloc = context.read<AdminDashboardBloc>();

      bool isAtEnd =
          _scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent;

      if (isAtEnd && !adminDashboardBloc.state.isEnd) {
        adminDashboardBloc.add(OnscrollEndEvent(true));
      } else if (!isAtEnd && adminDashboardBloc.state.isEnd) {
        adminDashboardBloc.add(OnscrollEndEvent(false));
      }
    });
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300), // Animation duration
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    super.initState();
  }

  _fabMenuListener(BuildContext context, AddState state) {
    if (state.isOpen) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isLarge = width > 900;
    bool isVeryLarge = width > 1200;
    Completer<void>? refreshCompleter;

    return Row(
      children: [
        Expanded(
          child: Scaffold(
            appBar: AppBar(
              title: Text('Dashboard'),
              forceMaterialTransparency: true,
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: BlocConsumer<AdminDashboardBloc, AdminDashboradState>(
                listener: (context, state) {
                  refreshCompleter?.complete();
                  refreshCompleter = null;
                },
                builder: (context, state) {
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            NotificationListener<ScrollMetricsNotification>(
                              onNotification: (notification) {
                                final canScroll =
                                    notification.metrics.maxScrollExtent > 0;
                                if (canScroll != state.canScroll) {
                                  context.read<AdminDashboardBloc>().add(
                                    CanScollEvent(canScroll),
                                  );
                                }
                                return false;
                              },
                              child: Stack(
                                children: [
                                  // if (state.isEnd)
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    controller: _scrollController,
                                    child: Row(
                                      spacing: 6,
                                      children:
                                          UserFilter.values
                                              .map(
                                                (e) => FilterChip(
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  showCheckmark: false,
                                                  label: Text(
                                                    e.name[0].toUpperCase() +
                                                        e.name.substring(1),
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  onSelected: (value) {
                                                    context
                                                        .read<
                                                          AdminDashboardBloc
                                                        >()
                                                        .add(
                                                          OnFilterChangeEvent(
                                                            e,
                                                          ),
                                                        );
                                                  },
                                                  selected: state.activeFilters
                                                      .contains(e),
                                                  shape: StadiumBorder(),
                                                ),
                                              )
                                              .toList(),
                                    ),
                                  ),
                                  if (state.isEnd && state.canScroll)
                                    Positioned(
                                      left: -5,
                                      child: IconButton.filled(
                                        iconSize: 15,
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () {
                                          final currentOffset =
                                              _scrollController.offset;
                                          final maxScrollExtent =
                                              _scrollController
                                                  .position
                                                  .maxScrollExtent;
                                          _scrollController.animateTo(
                                            (currentOffset - 250).clamp(
                                              0,
                                              maxScrollExtent,
                                            ),
                                            duration: Duration(
                                              milliseconds: 200,
                                            ),
                                            curve: Curves.easeInOut,
                                          );
                                        },
                                        icon: Icon(
                                          Icons.arrow_back_ios_rounded,
                                        ),
                                      ),
                                    ),
                                  if (!state.isEnd && state.canScroll)
                                    Positioned(
                                      top: 0,
                                      right: -4,
                                      child: IconButton.filled(
                                        iconSize: 15,
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () {
                                          final currentOffset =
                                              _scrollController.offset;
                                          final maxScrollExtent =
                                              _scrollController
                                                  .position
                                                  .maxScrollExtent;
                                          _scrollController.animateTo(
                                            (currentOffset + 250).clamp(
                                              0,
                                              maxScrollExtent,
                                            ),
                                            duration: Duration(
                                              milliseconds: 200,
                                            ),
                                            curve: Curves.easeInOut,
                                          );
                                        },
                                        icon: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                            // BlocBuilder<AdminDashboardBloc, AdminDashboradState>(
                            //   builder: (context, state) {
                            //     return

                            //   },
                            // ),
                            SizedBox(height: 12),

                            if (state is AdminDashboardLoading)
                              Expanded(
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            if (state is AdminDashboardError)
                              Expanded(
                                child: Center(
                                  child: Text(
                                    state.error,
                                    style: TextStyle(
                                      color:
                                          Theme.of(context).colorScheme.error,
                                    ),
                                  ),
                                ),
                              ),

                            if (state is AdminDashboardLoaded)
                              state.myUsers.isEmpty
                                  ? Expanded(
                                    child: LayoutBuilder(
                                      builder: (context, constraints) {
                                        return RefreshIndicator(
                                          onRefresh: () {
                                            refreshCompleter =
                                                Completer<void>();
                                            context
                                                .read<AdminDashboardBloc>()
                                                .add(FetchAllUsersEvent());
                                            return refreshCompleter!.future;
                                          },

                                          child: SingleChildScrollView(
                                            physics:
                                                AlwaysScrollableScrollPhysics(),
                                            child: ConstrainedBox(
                                              constraints: BoxConstraints(
                                                minHeight:
                                                    constraints.maxHeight,
                                              ),
                                              child: Center(
                                                child: Text('No Users'),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                  : Expanded(
                                    child: RefreshIndicator(
                                      onRefresh: () {
                                        refreshCompleter = Completer<void>();
                                        context.read<AdminDashboardBloc>().add(
                                          FetchAllUsersEvent(),
                                        );
                                        return refreshCompleter!.future;
                                      },
                                      child: ListView.builder(
                                        itemCount: state.myUsers.length,
                                        itemBuilder: (context, index) {
                                          MyUser user = state.myUsers[index];

                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 4,
                                            ),
                                            child: InkWell(
                                              onTap:
                                                  () =>
                                                      isLarge
                                                          ? context
                                                              .read<
                                                                AdminDashboardBloc
                                                              >()
                                                              .add(
                                                                OnSelectedUser(
                                                                  user,
                                                                ),
                                                              )
                                                          : Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder:
                                                                  (
                                                                    context,
                                                                  ) => UserDetails(
                                                                    uid:
                                                                        user.uid,
                                                                  ),
                                                            ),
                                                          ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: AdminDashboardUserCard(
                                                user: user,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                      ),
                      if (isLarge)
                        Expanded(
                          child: Scaffold(
                            body: BlocBuilder<
                              AdminDashboardBloc,
                              AdminDashboradState
                            >(
                              builder: (contex, st) {
                                return st.selectedUser == null
                                    ? Center(child: Text('No user selected'))
                                    : UserDetails(uid: st.selectedUser!.uid);
                              },
                            ),
                          ),
                        ),
                      if (isVeryLarge)
                        if (context.read<AdminDashboardBloc>().state
                            is AdminDashboardLoaded)
                          Expanded(
                            child: Scaffold(
                              body: BlocBuilder<
                                UserDetailsBloc,
                                UserDetailsState
                              >(
                                builder: (contex, st) {
                                  return st.selectedBill == null
                                      ? Center(child: Text('No bill selected'))
                                      : BillDetails(
                                        bi: st.selectedBill!,
                                        myUser: state.selectedUser,
                                      );
                                },
                              ),
                            ),
                          ),
                    ],
                  );
                },
              ),
            ),
            drawer: Drawer(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Trizone ISD\n',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: appVersion,
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.file_download_outlined),
                            title: Text('Download CSV'),
                            onTap:
                                () => showDialog(
                                  context: context,
                                  builder: (context) => DownloadCsvDialog(),
                                ),
                          ),

                          ListTile(
                            leading: Icon(Icons.groups),
                            title: Text('Manage Users'),
                            onTap:
                                () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Deactives(),
                                  ),
                                ),
                          ),
                          ListTile(
                            leading: Icon(Icons.logout_rounded),
                            title: Text('Logout'),
                            onTap: () {
                              context.read<AuthBloc>().add(OnLogoutPressed());
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButton: BlocConsumer<AddCubit, AddState>(
              listener: _fabMenuListener,
              builder: (context, state) {
                bool isOpen = state.isOpen;
                return Column(
                  spacing: 6,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SlideTransition(
                      position: _slideAnimation,

                      child: AnimatedOpacity(
                        duration: Duration(milliseconds: 300),
                        opacity: isOpen ? 1 : 0,
                        child: Column(
                          children: [
                            FloatingActionButton(
                              heroTag: 'Incentives',
                              mini: true,
                              onPressed:
                                  () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => IncentivesPage(),
                                    ),
                                  ),

                              child: Icon(Icons.attach_money_rounded),
                            ),
                            FloatingActionButton(
                              heroTag: 'addUser',
                              mini: true,
                              onPressed:
                                  () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => Scaffold(
                                            appBar: AppBar(
                                              title: Text('Add User'),
                                              forceMaterialTransparency: true,
                                            ),
                                            body: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 20,
                                                  ),
                                              child: Signup(),
                                            ),
                                          ),
                                    ),
                                  ),
                              child: Icon(Icons.person_outline_rounded),
                            ),
                          ],
                        ),
                      ),
                    ),
                    FloatingActionButton(
                      heroTag: 'add',
                      onPressed: () {
                        context.read<AddCubit>().toggleFloatingActionButton();
                      },
                      child: AnimatedRotation(
                        duration: Duration(milliseconds: 300),
                        turns: isOpen ? 1 : 1,
                        child: Icon(isOpen ? Icons.close : Icons.add_rounded),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
