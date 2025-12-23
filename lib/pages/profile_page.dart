import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../providers/user_provider.dart';
import 'package:provider/provider.dart';

/// Pantalla de perfil
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;
    final auth = AuthService();
    final firestore = FirestoreService();

    final nameCtrl = TextEditingController();
    final emailCtrl =
    TextEditingController(text: user.email);

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
                controller: nameCtrl,
                decoration:
                const InputDecoration(labelText: 'Nombre')),
            TextField(
                controller: emailCtrl,
                decoration:
                const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 16),
            ElevatedButton(
              child: const Text('Guardar'),
              onPressed: () async {
                await auth.updateEmail(emailCtrl.text);
                await firestore.updateUser(
                    user.uid,
                    nameCtrl.text,
                    emailCtrl.text);

                Provider.of<UserProvider>(context,
                    listen: false)
                    .setName(nameCtrl.text);
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red),
              child: const Text('Cerrar sesión'),
              onPressed: () async {
                await auth.logout();
                Provider.of<UserProvider>(context,
                    listen: false)
                    .clear();
                Navigator.pushNamedAndRemoveUntil(
                    context, '/', (_) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}
