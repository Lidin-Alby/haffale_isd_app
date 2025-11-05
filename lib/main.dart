import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:isd_application/auth_wrapper.dart';
import 'package:isd_application/features/admin/presentation/home_screen.dart';
import 'package:isd_application/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      home: HomeScreen(),
    );
  }
}
