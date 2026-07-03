import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/auth_wrapper.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/auth_gate.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/auth_screen.dart';

import 'package:isd_application/features/auth/bloc/auth_bloc.dart'
    hide AuthBloc;
import 'package:isd_application/features/auth/presentation/auth_check.dart';
import 'package:isd_application/features/category_and_products/bloc/category_and_products_bloc.dart';
import 'package:isd_application/features/category_and_products/bloc/new_category_bloc.dart';
import 'package:isd_application/features/dashboard/bloc/admin_dashboard_bloc.dart';
import 'package:isd_application/features/deactivates/bloc/deactive_bloc.dart';
import 'package:isd_application/features/details/bloc/user_details_bloc.dart';
import 'package:isd_application/features/incentive/bloc/incentive_bloc.dart';
import 'package:isd_application/features/user_manager/presentation/every_users.dart';

import 'package:isd_application/firebase_options.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/screens/admin_dashboard.dart';
import 'package:isd_application/features%20new/dashboard_promoter/presentation/screens/promoter_dashboard_screen.dart';
import 'package:isd_application/screens/admin_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await initDependencies();

  runApp(
    BlocProvider.value(
      value: sl<AuthBloc>()..add(AuthStarted()),
      child: MyRealApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(create: (context) => AuthBloc()),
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

class MyRealApp extends StatelessWidget {
  const MyRealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          titleTextStyle: myFont.copyWith(
            color: Color(0xff003FB1),
            fontWeight: FontWeight.w500,
            fontSize: 20,
            letterSpacing: .5,
          ),
          // TextStyle(fontFamily: GoogleFonts(),
          //
          // ),
          shape: Border(bottom: BorderSide(color: Color(0xffC3C5D7))),
        ),
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xff003FB1),
          onPrimary: Color(0xffF8F9FA),
          secondary: Color(0xffC3C5D7),
          onSecondary: Color(0xff434654),
          error: Color(0xffBA1A1A),
          onError: Color(0xffFFDAD6),
          surface: Color(0xffF8F9FA),
          onSurface: Color(0xff434654),
        ),
        dividerTheme: DividerThemeData(color: Color(0xffC3C5D7), space: 0),
      ),
      home: AdminDashboard(),
    );
  }
}
