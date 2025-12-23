import 'package:flutter/material.dart';

/// Provider global para datos del usuario
class UserProvider extends ChangeNotifier {
  String _name = '';

  /// Obtiene el nombre
  String get name => _name;

  /// Actualiza el nombre y notifica a la UI
  void setName(String newName) {
    _name = newName;
    notifyListeners();
  }

  /// Limpia el estado al cerrar sesión
  void clear() {
    _name = '';
    notifyListeners();
  }
}
