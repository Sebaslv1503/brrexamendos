/// Modelo de usuario de la aplicación
class AppUser {
  final String uid;
  final String name;
  final double latitude;
  final double longitude;
  final DateTime createdAt;

  AppUser({
    required this.uid,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
  });

  /// Convierte el modelo a Map para Firestore
  Map<String, dynamic> toMap(String email) {
    return {
      'name': name,
      'email': email,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt,
    };
  }
}
