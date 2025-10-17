// ignore_for_file: avoid_print, use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_first_app/Components/email_text_field.dart';
import 'package:my_first_app/Components/custom_button.dart';
import 'package:my_first_app/Components/password_field.dart';
import 'package:my_first_app/Components/text_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<StatefulWidget> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final emailaddress = TextEditingController();
  final password = TextEditingController();
  String? emailError;
  String? passwordError;
  @override
  void dispose() {
    password.dispose();
    emailaddress.dispose();
    super.dispose();
  }

  Future<void> createUserWithEmailAndPassword() async {
    setState(() {
      emailError = null;
      passwordError = null;
    });
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailaddress.text.trim(),
        password: password.text.trim(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Account created successfully! Redirect to Login Page?',
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 5),
          action: SnackBarAction(
            label: 'Login',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        if (e.code == 'invalid-email') {
          emailError = 'Invalid Email!';
        } else if (e.code == 'email-already-in-use') {
          emailError = 'User Already exists!';
        } else if (e.message!.contains('8')) {
          passwordError = '[Password must contains 8 characters]';
        } else {
          passwordError = e.message;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(
          context,
        ).unfocus(); // 👈 removes focus when tapping outside
      },
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'Sign Up.',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                ),
              ),
              EmailTextfield(
                emailaddress: emailaddress,
                errorEmail: emailError,
                errorColor: Colors.red,
              ),
              PasswordField(password: password, passwordError: passwordError),
              CustomButtons(
                text: 'Sign Up',
                onPressed: () async {
                  await createUserWithEmailAndPassword();
                },
              ),
              TextButtons(
                text: 'Already have an account? Login now',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
