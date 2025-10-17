import 'package:flutter/material.dart';

class EmailTextfield extends StatelessWidget {
  final TextEditingController emailaddress;
  String? errorEmail;
  Color errorColor;
  EmailTextfield({
    super.key,
    required this.emailaddress,
    required this.errorEmail,
    required this.errorColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: TextField(
        controller: emailaddress,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          errorText: errorEmail,
          errorStyle: TextStyle(color: errorColor),
          hintText: 'Enter Email',
          prefixIcon: const Icon(Icons.person),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(40)),
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
          ),
        ),
      ),
    );
  }
}
