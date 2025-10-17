import 'package:flutter/material.dart';
import 'package:my_first_app/Components/email_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_first_app/Components/custom_button.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});
  @override
  State<StatefulWidget> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailaddress = TextEditingController();
  String? emailError;
  Color errorColor = Colors.red;

  Future<void> forgotPassword() async {
    setState(() {
      emailError = null;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailaddress.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorColor = Colors.red;
        if (e.code == 'channel-error') {
          emailError = 'Please Enter email address';
        } else if (e.code == 'invalid-email') {
          emailError = 'Inavlid Email';
        } else if (e.code == 'user-not-found') {
          emailError = 'User does not exist';
        } else {
          emailError = e.code;
        }
      });
    } finally {
      if (emailError == null) {
        setState(() {
          errorColor = Colors.green;
          emailError = 'Password reset link sent successfully!';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'Enter Email Address.',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                ),
              ),
              EmailTextfield(
                emailaddress: emailaddress,
                errorEmail: emailError,
                errorColor: errorColor,
              ),
              CustomButtons(
                text: "Send Reset Mail",
                onPressed: () async {
                  await forgotPassword();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
