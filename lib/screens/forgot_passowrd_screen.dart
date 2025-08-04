import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:isd_application/widgets/my_text_field.dart';

class ForgotPassowrdScreen extends StatefulWidget {
  const ForgotPassowrdScreen({super.key});

  @override
  State<ForgotPassowrdScreen> createState() => _ForgotPassowrdScreenState();
}

class _ForgotPassowrdScreenState extends State<ForgotPassowrdScreen> {
  TextEditingController emailController = TextEditingController();
  String? _errorMessage;
  bool success = false;
  bool isLoading = false;
  sendForgotMail() async {
    setState(() {
      isLoading = true;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      success = true;
      _errorMessage = null;
    } on FirebaseAuthException catch (e) {
      setState(() {
        _errorMessage = e.message;
      });
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            MyTextField(controller: emailController, label: 'Email'),
            SizedBox(height: 22),
            isLoading
                ? CircularProgressIndicator()
                : FilledButton(
                  onPressed: sendForgotMail,
                  child: Text('Confirm'),
                ),
            if (success)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Text(
                  'Reset mail was send successfully',
                  style: const TextStyle(color: Colors.green),
                  textAlign: TextAlign.center,
                ),
              ),
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
