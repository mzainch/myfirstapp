// ignore_for_file: avoid_print

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_first_app/Components/email_text_field.dart';
import 'package:my_first_app/Components/custom_button.dart';
import 'package:my_first_app/Components/password_field.dart';
import 'package:my_first_app/Components/text_button.dart';
import 'package:my_first_app/Pages/forgotpassword.dart';
import 'package:my_first_app/Pages/signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<StatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailaddress = TextEditingController();
  final password = TextEditingController();
  bool _isLoading = false;
  String? emailError;
  String? passwordError;

  Future<void> loginUser() async {
    setState(() {
      emailError = null;
      passwordError = null;
      _isLoading = true;
    });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailaddress.text.trim(),
        password: password.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        if (e.code == 'invalid-email') {
          emailError = 'Please enter a valid email address.';
        } else if (e.code == 'user-not-found') {
          emailError = 'User does not Exist!';
        } else if (e.code == 'channel-error') {
          passwordError = 'Please enter correct credentials';
        } else if (e.code == 'too-many-requests') {
          passwordError = 'Too many request! Try again after some time';
        } else {
          passwordError = 'Incorrect Password';
        }
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); //removes focus when tapping outside
      },
      child: _isLoading
          ? Container(
              color: Colors.white,
              child: const Center(child: CircularProgressIndicator()),
            )
          : Scaffold(
              backgroundColor: const Color.fromARGB(255, 255, 255, 255),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: const Text(
                        'Login.',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    EmailTextfield(
                      emailaddress: emailaddress,
                      errorEmail: emailError,
                      errorColor: Colors.red,
                    ),
                    PasswordField(
                      password: password,
                      passwordError: passwordError,
                    ),
                    CustomButtons(
                      text: 'Login',
                      onPressed: () async {
                        FocusScope.of(context).unfocus();
                        await loginUser();
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButtons(
                          text: 'Forgot Password?',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ForgotPassword(),
                              ),
                            );
                          },
                        ),
                        TextButtons(
                          text: 'Don\'t have an account? Sign up Now!',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupPage(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
