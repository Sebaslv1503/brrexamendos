import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Servicio de Firebase Cloud Messaging
class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// Inicializa permisos y suscripción a topic
  Future<void> init() async {
    await _messaging.requestPermission();

    // Suscripción global para recibir notificaciones desde Firebase Console
    await _messaging.subscribeToTopic('global');

    // Escucha mensajes cuando la app está en foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      FirebaseFirestore.instance.collection('notifications').add({
        'title': message.notification?.title ?? 'Notificación',
        'body': message.notification?.body ?? '',
        'date': Timestamp.now(),
        'source': 'firebase',
      });
    });
  }
}
