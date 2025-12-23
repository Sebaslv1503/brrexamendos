import 'package:geolocator/geolocator.dart';

/// Servicio de ubicación
class LocationService {
  /// Obtiene la ubicación actual del usuario
  Future<Position?> getLocation() async {
    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      return null;
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }
}
