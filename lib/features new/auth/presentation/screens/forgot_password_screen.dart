import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/features%20new/auth/domain/validators/signup_validator.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/password_reset_cubit.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController emailController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change password')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocProvider(
          create: (context) => sl<PasswordResetCubit>(),
          child: BlocBuilder<PasswordResetCubit, PasswordResetState>(
            builder: (context, state) {
              return Form(
                key: _formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyTextField(
                      controller: emailController,
                      label: 'Email',
                      validator: (value) => SignupValidator.email(value),
                    ),
                    SizedBox(height: 22),
                    state is PasswordResetProcessing
                        ? CircularProgressIndicator()
                        : FilledButton(
                          onPressed: () {
                            if (!_formkey.currentState!.validate()) {
                              return;
                            }
                            context.read<PasswordResetCubit>().onPasswordReset(
                              emailController.text.trim(),
                            );
                          },
                          child: Text('Confirm'),
                        ),
                    if (state is PasswordResetSuccess)
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: Text(
                          'Your password reset email has been sent. Kindly check your inbox and, if necessary, your spam folder to locate the message.',
                          style: const TextStyle(color: Colors.green),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    if (state is PasswordResetError)
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: Text(
                          state.error!,
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
