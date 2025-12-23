import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';

class GyroscopeService {
  StreamSubscription? _subscription;

  void start(void Function(double x, double y, double z) onData) {
    _subscription = gyroscopeEvents.listen((event) {
      onData(event.x, event.y, event.z);
    });
  }

  void stop() {
    _subscription?.cancel();
  }
}
