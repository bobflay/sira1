import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:sira/domain/services/mock_data_service.dart';
import 'package:sira/presentation/providers/auth_provider.dart';

class RouteMapScreen extends StatelessWidget {
  const RouteMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final route = MockDataService.getMockRoute(user?.id ?? '1');
    
    final markers = route.items.asMap().entries.map((entry) {
      final client = entry.value.client!;
      return Marker(
        point: LatLng(client.latitude, client.longitude),
        width: 40,
        height: 40,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: Text(
                '${entry.key + 1}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Carte de tournée'),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(33.5731, -7.5898),
          initialZoom: 12,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.sira.app',
          ),
          MarkerLayer(markers: markers),
        ],
      ),
    );
  }
}
