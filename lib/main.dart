import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/auth_wrapper.dart';
import 'package:isd_application/firebase_options.dart';
import 'package:isd_application/screens/admin_home_screen.dart';
import 'package:isd_application/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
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

          // primarySwatch: MaterialColor(0xFF000000, {
          //   50: Color(0xFFF3E5F5),
          //   100: Color(0xFFE1BEE7),
          //   200: Color(0xFFCE93D8),
          //   300: Color(0xFFBA68C8),
          //   400: Color(0xFFAB47BC),
          //   500: Color(0xFF9C27B0), // This is typically your primary color
          //   600: Color(0xFF8E24AA),
          //   700:
          //       Colors
          //           .black, // This is a good candidate for the 'primary' argument
          //   800: Color(0xFF6A1B9A),
          //   900: Color(0xFF4A148C),
          // }
          // ),
        ),
      ),
      home: AdminHomeScreen(),
    );
  }
}
