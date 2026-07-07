import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/presentation/bloc/auth_bloc.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/auth_gate.dart';

import 'package:isd_application/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await initDependencies();

  runApp(
    BlocProvider.value(
      value: sl<AuthBloc>()..add(AuthStarted()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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
      home: AuthGate(),
    );
  }
}
