import 'package:flutter/material.dart';

class BasicText extends StatelessWidget {
  final String text;

  const BasicText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: const TextStyle(fontSize: 18));
  }
}
