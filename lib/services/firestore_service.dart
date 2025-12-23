import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

/// Servicio de acceso a Firestore
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Guarda o actualiza un usuario
  Future<void> saveUser(AppUser user, String email) async {
    await _db.collection('users').doc(user.uid).set(
      user.toMap(email),
      SetOptions(merge: true),
    );
  }

  /// Stream en tiempo real de usuarios
  Stream<QuerySnapshot> getUsers() {
    return _db
        .collection('users')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// Actualiza nombre y correo
  Future<void> updateUser(
      String uid, String name, String email) async {
    await _db.collection('users').doc(uid).update({
      'name': name,
      'email': email,
    });
  }
}
