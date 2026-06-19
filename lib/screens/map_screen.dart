import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../models/camera.dart';
import '../providers/auth_provider.dart';
import '../services/api.dart';
import '../theme.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late Future<List<CameraModel>> _future;

  @override
  void initState() {
    super.initState();
    final token = context.read<AuthProvider>().token!;
    _future = Api(token).getCameras();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CameraModel>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError || !snap.hasData || snap.data!.isEmpty) {
          return Center(
            child: Text(
              'Aucune caméra à afficher.',
              style: TextStyle(color: Colors.grey[600]),
            ),
          );
        }

        final cameras = snap.data!;
        final center = LatLng(cameras.first.latitude, cameras.first.longitude);

        return FlutterMap(
          options: MapOptions(initialCenter: center, initialZoom: 13),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.smartcity_dashboard',
            ),
            MarkerLayer(
              markers: cameras
                  .map(
                    (cam) => Marker(
                      point: LatLng(cam.latitude, cam.longitude),
                      width: 44,
                      height: 44,
                      child: Tooltip(
                        message: '${cam.name}\n${cam.location}',
                        child: Icon(
                          cam.restricted
                              ? Icons.gpp_maybe
                              : Icons.videocam,
                          color: cam.restricted
                              ? const Color(0xFFE03131)
                              : seedColor,
                          size: 36,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}
