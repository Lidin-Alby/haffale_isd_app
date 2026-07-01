import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/login.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/login_cubit.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/widgets/login_container.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/widgets/signup_container.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final ValueNotifier<bool> _isLogin = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: ValueListenableBuilder(
              valueListenable: _isLogin,
              builder: (context, value, child) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (value)
                      Column(
                        children: [
                          Image.asset(
                            'assets/images/icon.png',
                            width: 100,
                            height: 100,
                          ),
                          Text(
                            'Trizone ISD',
                            style: myFont.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 16),

                          SizedBox(
                            width: 250,
                            child: Text(
                              'Access your corporate performance dashboard and track earned rewards securely.',
                              style: myFont.copyWith(color: Color(0xff434654)),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    BlocProvider(
                      create: (context) => LoginCubit(sl<Login>()),
                      child: BlocBuilder<LoginCubit, LoginState>(
                        builder: (context, state) {
                          return value ? LoginContainer() : SignupContainer();
                        },
                      ),
                    ),
                    SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        _isLogin.value = !value;
                      },
                      child: Text(
                        value
                            ? 'Don\'t have an account? Sign up'
                            : 'Already have an account? Login',
                      ),
                    ),
                    SizedBox(height: 100),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
