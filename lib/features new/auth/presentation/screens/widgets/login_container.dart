import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/auth/domain/validators/signup_validator.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/login_cubit.dart';
import 'package:isd_application/features%20new/auth/presentation/screens/forgot_password_screen.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class LoginContainer extends StatefulWidget {
  const LoginContainer({super.key});

  @override
  State<LoginContainer> createState() => _LoginContainerState();
}

class _LoginContainerState extends State<LoginContainer> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MyContainer(
      padding: 32,
      child: Column(
        // spacing: 16,
        children: [
          MyTextField(
            controller: emailController,
            placeholder: '',
            label: 'Email',
            validator: (value) => SignupValidator.email(value),
          ),
          SizedBox(height: 16),
          MyTextField(
            controller: passwordController,
            placeholder: '',
            label: 'Password',
            validator: (value) => SignupValidator.password(value),
          ),

          Align(
            alignment: AlignmentGeometry.bottomLeft,
            child: TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: Color(0xff434654),
              ),
              onPressed:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgotPasswordScreen(),
                    ),
                  ),
              child: Text('Forgot Password?'),
            ),
          ),
          SizedBox(),
          SizedBox(height: 16),

          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              if (state is LoginLoading) {
                return CircularProgressIndicator();
              }

              return Column(
                spacing: 16,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      iconAlignment: IconAlignment.end,
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      onPressed:
                          () => context.read<LoginCubit>().onLoginSubmit(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          ),
                      icon: Icon(Icons.arrow_forward),
                      label: Text('Login'),
                    ),
                  ),
                  if (state is LoginError)
                    Text(
                      state.message!,
                      style: myFont.copyWith(color: Colors.red[800]),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
