import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:fluster/fluster.dart';
import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:mouqawel_app/fluster_screen.dart';
import 'package:mouqawel_app/info_window.dart';

class MapMarker extends Clusterable {
  final String id;
  final LatLng position;
  final String type;
  final BitmapDescriptor icon;

  MapMarker({
    required this.id,
    required this.position,
    required this.type,
    required this.icon,
    isCluster = false,
    clusterId,
    pointsSize,
    childMarkerId,
  }) : super(
          markerId: id,
          latitude: position.latitude,
          longitude: position.longitude,
          isCluster: isCluster,
          clusterId: clusterId,
          pointsSize: pointsSize,
          childMarkerId: childMarkerId,
        );

// Helper method to load a specific circle image based on the points size
  Future<ByteData> _getClusterCircleImage(int pointsSize) async {
    String imagePath;
    if (pointsSize < 5) {
      imagePath = 'assets/images/greencircle.png';
    } else if (pointsSize >= 5 && pointsSize < 10) {
      imagePath = 'assets/images/yellowcircle.png';
    } else {
      imagePath = 'assets/images/redcircle.png';
    }

    // Load the appropriate image
    return await rootBundle.load(imagePath);
  }

  // Helper method to create a BitmapDescriptor with text on top of an existing image
  Future<BitmapDescriptor> _createClusterIconWithText(
      String text, int pointsSize) async {
    // Load the greencircle.png from assets
    final ByteData data = await _getClusterCircleImage(pointsSize);

    final ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: 80, // Adjust width and height as needed
      targetHeight: 80,
    );
    final ui.FrameInfo fi = await codec.getNextFrame();

    // Create a picture recorder
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);

    // Draw the loaded image
    final Paint paint = Paint();
    canvas.drawImage(fi.image, Offset.zero, paint);

    // Add text on top of the image
    TextPainter painter = TextPainter(textDirection: TextDirection.ltr);
    painter.text = TextSpan(
      text: text, // Display the cluster size or "99"
      style: const TextStyle(
        fontSize: 20.0,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
    painter.layout();
    painter.paint(
      canvas,
      Offset((80 - painter.width) / 2,
          (80 - painter.height) / 2), // Center the text
    );

    // Convert to image and create BitmapDescriptor
    final ui.Image finalImage =
        await pictureRecorder.endRecording().toImage(80, 80);
    final ByteData? byteData =
        await finalImage.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.bytes(byteData!.buffer.asUint8List());
  }

  // Synchronous method to return a Marker
  Future<Marker> toMarker(
    BitmapDescriptor yellowMarker,
    BitmapDescriptor compassMarker,
    BitmapDescriptor redMarker,
    BitmapDescriptor blueMarker,
    BitmapDescriptor clusterMarker,
    CustomInfoWindowController
        customInfoWindowController, // Pass the controller
    BuildContext context,
    GoogleMapController? mapController,
    // Pass the context to access images or resources
  ) async {
    if (isCluster!) {
      // If it's a cluster, create the cluster icon with the actual number of points
      final BitmapDescriptor clusterWithText =
          await _createClusterIconWithText(pointsSize.toString(), pointsSize!);
      return Marker(
        markerId: MarkerId(id),
        position: LatLng(position.latitude, position.longitude),
        icon: clusterWithText,
        onTap: () async {
          // Zoom into the cluster
          if (mapController != null) {
            // Get the current zoom level asynchronously
            double currentZoom = await mapController.getZoomLevel();
            mapController.animateCamera(
              CameraUpdate.newLatLngZoom(
                LatLng(
                    position.latitude, position.longitude), // Cluster position
                (currentZoom + 2).clamp(0, 20), // Add 7 to current zoom level
              ),
            );
          }
        },
        infoWindow: InfoWindow(
          title: '$pointsSize Entreprises',
        ),
      );
    }

    // Choose the appropriate icon based on the marker type for individual markers
    BitmapDescriptor markerIcon;
    String _imagePath;
    String _activity;

    switch (type) {
      case 'Entreprise':
        markerIcon = yellowMarker;
        _imagePath = 'assets/images/building.png';
        _activity = 'Entreprise';
        break;
      case 'Expert Géomètre':
        markerIcon = compassMarker;
        _imagePath = 'assets/images/drawing-compass.png';
        _activity = 'Expert Géomètre';

        break;
      case 'Controleur technique':
        markerIcon = redMarker;
        _imagePath = 'assets/images/hammer.png';
        _activity = 'Controleur technique';

        break;
      case 'Bureau d\'études':
        markerIcon = blueMarker;
        _imagePath = 'assets/images/pencil.png';
        _activity = 'Bureau d\'études';
        break;
      default:
        markerIcon = icon;
        _imagePath = 'assets/images/launcher_logo.jpg';
        _activity = 'Entreprise';
      // Default icon if type doesn't match
    }

    return Marker(
      markerId: MarkerId(id),
      position: LatLng(position.latitude, position.longitude),
      icon: markerIcon,
      onTap: () {
        // Show custom InfoWindow with an image and text
        customInfoWindowController.addInfoWindow!(
          info_window(
              activity: _activity,
              imagePath: _imagePath,
              mapMarker: this,
              onActivityClick: () {
                print(
                    "onActivityClick triggered for activity: $_activity"); // Add this

                FlusterScreen.flusterScreenKey.currentState
                    ?.filterMarkersByActivity(_activity);
              }),
          LatLng(position.latitude, position.longitude),
        );
      },
    );
  }
}
