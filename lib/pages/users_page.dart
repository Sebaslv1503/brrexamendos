import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';

/// Pantalla de listado de usuarios
class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Usuarios')),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestore.getUsers(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
                child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: snapshot.data!.docs.map((doc) {
              final data =
              doc.data() as Map<String, dynamic>;

              return Card(
                child: ListTile(
                  title: Text(data['name'] ?? ''),
                  subtitle: Text(
                      '${data['email']}\nLat: ${data['latitude']} | Lng: ${data['longitude']}'),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
