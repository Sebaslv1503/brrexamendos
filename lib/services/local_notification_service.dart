import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Servicio para notificaciones locales
class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  /// Inicializa notificaciones locales
  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
  }
}
