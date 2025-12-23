import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';

import '../providers/user_provider.dart';
import '../services/location_service.dart';
import '../services/gyroscope_service.dart';
import '../services/shake_sensor_service.dart';

/// Pantalla principal
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final LocationService _locationService = LocationService();
  final GyroscopeService _gyroscopeService = GyroscopeService();
  final ShakeSensorService _shakeSensorService = ShakeSensorService();

  Position? _position;
  double gyroX = 0;
  double gyroY = 0;

  @override
  void initState() {
    super.initState();

    /// Giroscopio activo
    _gyroscopeService.start((x, y, z) {
      setState(() {
        gyroX = x;
        gyroY = y;
      });
    });

    /// Sensor creativo: sacudir para actualizar ubicación
    _shakeSensorService.start(() async {
      final pos = await _locationService.getLocation();
      if (mounted) {
        setState(() {
          _position = pos;
        });
      }
    });
  }

  @override
  void dispose() {
    _gyroscopeService.stop();
    _shakeSensorService.stop();
    super.dispose();
  }

  Future<void> _getLocation() async {
    final pos = await _locationService.getLocation();
    setState(() {
      _position = pos;
    });
  }

  @override
  Widget build(BuildContext context) {
    final name = Provider.of<UserProvider>(context).name;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            tooltip: 'Notificaciones',
            onPressed: () =>
                Navigator.pushNamed(context, '/notifications'),
          ),
          IconButton(
            icon: const Icon(Icons.people),
            tooltip: 'Usuarios',
            onPressed: () =>
                Navigator.pushNamed(context, '/users'),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Perfil',
            onPressed: () =>
                Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.account_circle,
                    size: 80, color: Colors.blue),
                const SizedBox(height: 16),

                Text(
                  'Bienvenido',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),

                Text(
                  name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const Divider(height: 32),

                ///  GIROSCOPIO
                const Text(
                  'Giroscopio',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text('Rotación X: ${gyroX.toStringAsFixed(2)}'),
                Text('Rotación Y: ${gyroY.toStringAsFixed(2)}'),

                const SizedBox(height: 16),

                ///  UBICACIÓN
                ElevatedButton.icon(
                  icon: const Icon(Icons.location_on),
                  label: const Text('Obtener ubicación'),
                  onPressed: _getLocation,
                ),

                const SizedBox(height: 8),

                _position != null
                    ? Column(
                  children: [
                    Text('Lat: ${_position!.latitude}'),
                    Text('Lng: ${_position!.longitude}'),
                  ],
                )
                    : const Text(
                  'Ubicación no obtenida',
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Sacude el dispositivo para actualizar la ubicación',
                  style: TextStyle(
                      fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
