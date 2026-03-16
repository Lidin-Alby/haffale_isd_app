import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/auth_wrapper.dart';

import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/features/auth/presentation/auth_check.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/new_category_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/features/deactivates/bloc/deactive_bloc.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/features/user_manager/presentation/every_users.dart';

import 'package:isd_application/firebase_options.dart';
import 'package:isd_application/screens/admin_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => AdminDashboardBloc()),

        BlocProvider(
          create:
              (context) => UserDetailsBloc(context.read<AdminDashboardBloc>()),
        ),
        BlocProvider(
          create:
              (context) =>
                  IncentiveBloc(context.read<AdminDashboardBloc>())
                    ..add(FetchIncentivesEvent()),
        ),
        BlocProvider(create: (context) => CategoryAndProductsBloc()),
        BlocProvider(
          create:
              (context) =>
                  NewCategoryBloc(context.read<CategoryAndProductsBloc>()),
        ),
        BlocProvider(create: (context) => DeactiveBloc()),
      ],

      child: MaterialApp(
        theme: ThemeData(
          appBarTheme: AppBarTheme(
            titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),

            centerTitle: true,
          ),

          visualDensity: VisualDensity.adaptivePlatformDensity,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Color(0xFF000000),
            primary: Colors.black,
            onPrimary: Colors.white,
            surfaceContainerHighest: Colors.grey.shade200,
            secondaryContainer: Colors.black,
            onSecondaryContainer: Colors.white,

            outlineVariant: Colors.black,
            primaryContainer: Colors.black,
            onPrimaryContainer: Colors.white,
            secondary: Colors.grey[300],
            surfaceContainerHigh: Colors.white,

            surfaceContainerLow: Colors.grey.shade200,

            // secondary: Colors.amber,
            // inversePrimary: Colors.red,
            // surfaceContainer: Colors.amber,
            // surfaceContainerHigh: Colors.amber,
            // scrim: Colors.amber,
            // surfaceTint: Colors.amber,
            // surfaceContainerLowest: Colors.amber,
            // surfaceBright: Colors.amber,
            // inverseSurface: Colors.amber,
            // outline: Colors.amber,
            // primaryFixed: Colors.amber,
            tertiary: Color.fromRGBO(70, 64, 51, 1),
            onTertiary: Colors.grey,
            onSecondary: Colors.grey,
            surface: Colors.white,
          ),
        ),
        home: AuthCheck(),
      ),
    );
  }
}
