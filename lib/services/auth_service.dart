import 'package:firebase_auth/firebase_auth.dart';

/// Servicio de autenticación
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Login de usuario
  Future<UserCredential> login(
      String email, String password) {
    return _auth.signInWithEmailAndPassword(
        email: email, password: password);
  }

  /// Actualiza el email
  Future<void> updateEmail(String email) async {
    await _auth.currentUser!.updateEmail(email);
  }

  /// Actualiza la contraseña
  Future<void> updatePassword(String password) async {
    await _auth.currentUser!.updatePassword(password);
  }

  /// Cierra sesión
  Future<void> logout() async {
    await _auth.signOut();
  }
}
