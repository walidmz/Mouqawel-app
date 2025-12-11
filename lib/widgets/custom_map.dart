import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomMap extends StatelessWidget {
  final Set<Marker> markers;
  final LatLng initialPosition;
  final double initialZoom;
  final Function(CameraPosition) onCameraMove;
  final Function(GoogleMapController) onMapCreated;

  const CustomMap({
    Key? key,
    required this.markers,
    required this.initialPosition,
    this.initialZoom = 7.0,
    required this.onCameraMove,
    required this.onMapCreated,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: initialPosition,
        zoom: initialZoom,
      ),
      markers: markers,
      myLocationButtonEnabled: false,
      myLocationEnabled: true,
      onMapCreated: onMapCreated,
      onCameraMove: onCameraMove,
    );
  }
}
