import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/features/auth/presentation/forgot_password.dart';
import 'package:isd_application/screens/signup_screen.dart';
import 'package:isd_application/widgets/my_tab_button.dart';
import 'package:isd_application/widgets/my_text_field.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    final authBloc = context.read<AuthBloc>();
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SingleChildScrollView(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {},
          builder: (context, state) {
            bool isLogin = authBloc.state.isLoginPage;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  height: isLogin ? height * 0.32 : height * .25,
                  duration: Duration(milliseconds: 200),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 12),
                          Text(
                            'Hey!',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            isLogin ? 'Welcome Back' : 'Join Now',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(top: 50, left: 20, right: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(35),
                      topRight: Radius.circular(35),
                    ),
                  ),
                  child: Column(
                    spacing: 6,

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          MyTabButton(
                            label: 'Login',
                            isSelected: isLogin,
                            onTap:
                                () => context.read<AuthBloc>().add(
                                  OnAuthToggleChange(true),
                                ),
                          ),
                          MyTabButton(
                            label: 'Sign Up',
                            isSelected: !isLogin,
                            onTap:
                                () => context.read<AuthBloc>().add(
                                  OnAuthToggleChange(false),
                                ),
                          ),
                        ],
                      ),
                      isLogin
                          ? Column(
                            spacing: 6,
                            children: [
                              SizedBox(height: 12),
                              MyTextField(
                                controller: _emailController,
                                label: 'Email',
                              ),
                              MyTextField(
                                obscureText: true,
                                controller: _passwordController,
                                label: 'Password',
                              ),
                              Align(
                                alignment: Alignment.bottomLeft,
                                child: TextButton(
                                  onPressed:
                                      () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => ForgotPassword(),
                                        ),
                                      ),
                                  child: Text(
                                    'Forgot password?',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8),

                              state.isLoading
                                  ? const CircularProgressIndicator()
                                  : FilledButton(
                                    onPressed: () {
                                      context.read<AuthBloc>().add(
                                        OnLoginPressed(
                                          email: _emailController.text.trim(),
                                          password:
                                              _passwordController.text.trim(),
                                        ),
                                      );
                                    },
                                    child: const Text('Login'),
                                  ),
                              if (state.error != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 16.0),
                                  child: Text(
                                    state.error!,
                                    style: const TextStyle(color: Colors.red),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              SizedBox(height: height * .3),
                            ],
                          )
                          : SignupScreen(),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
