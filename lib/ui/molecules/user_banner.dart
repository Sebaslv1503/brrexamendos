import 'package:flutter/material.dart';

class UserBanner extends StatelessWidget {
  final String name;

  const UserBanner({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Usuario: $name',
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}
