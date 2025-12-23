import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'providers/user_provider.dart';
import 'routes.dart';
import 'services/local_notification_service.dart';
import 'services/notification_service.dart';

/// Punto de entrada de la aplicación
/// Inicializa Firebase y los servicios globales
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialización de Firebase
  await Firebase.initializeApp();

  // Inicialización de notificaciones locales
  await LocalNotificationService.init();

  // Inicialización de Firebase Cloud Messaging
  await NotificationService().init();

  runApp(const MyApp());
}

/// Widget raíz de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: appRoutes,

        // Tema global para mejorar la UX
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 2,
          ),
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}
