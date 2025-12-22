import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/widgets/my_text_field.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change password')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            return Column(
              children: [
                MyTextField(controller: emailController, label: 'Email'),
                SizedBox(height: 22),
                state.changePasswordLoading
                    ? CircularProgressIndicator()
                    : FilledButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          OnChangePasswordPressed(emailController.text.trim()),
                        );
                      },
                      child: Text('Confirm'),
                    ),
                if (state.changePasswordSuccess)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Your password reset email has been sent. Kindly check your inbox and, if necessary, your spam folder to locate the message.',
                      style: const TextStyle(color: Colors.green),
                      textAlign: TextAlign.center,
                    ),
                  ),
                if (state.changePasswordError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      state.changePasswordError!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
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
