import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPickerScreen extends StatefulWidget {
  const MapPickerScreen({super.key});

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  LatLng? selectedPosition;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pick Location"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              if (selectedPosition != null) {
                Navigator.pop(context, {
                  "lat": selectedPosition!.latitude,
                  "lng": selectedPosition!.longitude,
                });
              }
            },
          )
        ],
      ),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(0.3476, 32.5825), // Kampala default
          zoom: 10,
        ),
        onTap: (position) {
          setState(() {
            selectedPosition = position;
          });
        },
        markers: selectedPosition == null
            ? {}
            : {
                Marker(
                  markerId: const MarkerId("picked"),
                  position: selectedPosition!,
                )
              },
      ),
    );
  }
}