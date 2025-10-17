import 'package:flutter/material.dart';

class TextButtons extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const TextButtons({super.key, required this.text, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.red,
          decorationColor: Colors.red,
          fontSize: 12,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
