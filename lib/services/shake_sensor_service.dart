import 'dart:async';
import 'dart:ui';
import 'package:sensors_plus/sensors_plus.dart';

class ShakeSensorService {
  StreamSubscription? _subscription;

  void start(VoidCallback onShake) {
    _subscription = accelerometerEvents.listen((event) {
      final magnitude =
          event.x * event.x + event.y * event.y + event.z * event.z;

      if (magnitude > 250) {
        onShake();
      }
    });
  }

  void stop() {
    _subscription?.cancel();
  }
}
