/*import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:mouqawel_app/place_model.dart';
import 'package:fluster/fluster.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Location _locationController = Location();
  GoogleMapController? _mapController;
  double _currentZoom = 7.0;

  static const LatLng _pYellow = LatLng(34.87472553512201, 9.649639812907381);
  static const LatLng _pCompass = LatLng(33, 10);
  static const LatLng _pBlue = LatLng(34.5, 9.8);
  static const LatLng _pRed = LatLng(34, 9.3);
  LatLng? _currenP;

  Set<MapMarker> _markers = {};

  @override
  void initState() {
    super.initState();
    _setCustomMarker();
  }

  void _setCustomMarker() async {
    final BitmapDescriptor yellowmarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/yellowmarker.png', // Path to your custom marker
    );
    final BitmapDescriptor compassmarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/compassmarker.png', // Path to your custom marker
    );
    final BitmapDescriptor bluemarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/bluemarker.png', // Path to your custom marker
    );
    final BitmapDescriptor redmarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/redmarker.png', // Path to your custom marker
    );

    setState(() {
      _markers.add(
        MapMarker(
          id: 'customMarker',
          position: _pYellow,
          icon: yellowmarker,
        ),
      );
      _markers.add(
        MapMarker(
          id: 'compassMarker',
          position: _pCompass,
          icon: compassmarker,
        ),
      );
      _markers.add(
        MapMarker(
          id: 'blueMarker',
          position: _pBlue,
          icon: bluemarker,
        ),
      );
      _markers.add(
        MapMarker(
          id: 'redMarker',
          position: _pRed,
          icon: redmarker,
        ),
      );
      if (_currenP != null) {
        _markers.add(
          MapMarker(
            id: 'currentLocation',
            position: _currenP!,
            icon: BitmapDescriptor.defaultMarker,
          ),
        );
      }
    });
  }

  late final Fluster<MapMarker> fluster = Fluster<MapMarker>(
    minZoom: 1,
    maxZoom: 7,
    radius: 150,
    extent: 2048,
    nodeSize: 64,
    points: _markers.toList(), // Convert the Set<MapMarker> to List<MapMarker>
    createCluster: (BaseCluster? cluster, double? lng, double? lat) =>
        MapMarker(
      id: cluster!.id.toString(),
      position: LatLng(lat!, lng!),
      icon: BitmapDescriptor.defaultMarker,
      isCluster: cluster.isCluster,
      clusterId: cluster.id,
      pointsSize: cluster.pointsSize,
      childMarkerId: cluster.childMarkerId,
    ),
  );
  final Future<String> _calculation = Future<String>.delayed(
    const Duration(seconds: 1),
    () => 'Data Loaded',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<String>(
        future: _calculation,
        builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // While waiting, show a loading spinner centered in the screen
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasData) {
            // When the future is complete, show the map in a Stack to avoid layout issues
            return Stack(
              children: [
                Positioned.fill(
                  child: GoogleMap(
                    initialCameraPosition: const CameraPosition(
                      target: _pYellow,
                      zoom: 7,
                    ),
                    markers: fluster
                        .clusters([-180, -85, 180, 85], _currentZoom.toInt())
                        .map((cluster) => cluster.toMarker())
                        .toSet(),
                    // markers: _markers,
                    myLocationButtonEnabled: false,
                    myLocationEnabled: true,
                    onMapCreated: (controller) {
                      fluster;
                    },
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: SizedBox(
                    width: 30,
                    height: 30,
                    child: FloatingActionButton(
                      onPressed: () {
                        getLocationUpdates();
                      },
                      child: const Icon(Icons.my_location, size: 20),
                    ),
                  ),
                ),
                Positioned(
                  top: 64,
                  right: 16,
                  child: SizedBox(
                    width: 30,
                    height: 30,
                    child: FloatingActionButton(
                        onPressed: () {
                          _mapController?.animateCamera(
                            CameraUpdate.newLatLngZoom(_pYellow,
                                7), // Move to _pYellow with zoom level 7
                          );
                        },
                        child: Image.asset(
                          'assets/images/tunisia.png',
                          height: 20,
                          width: 20,
                        )),
                  ),
                ),
                Positioned(
                  top: 112,
                  right: 16,
                  child: SizedBox(
                    width: 30,
                    height: 30,
                    child: FloatingActionButton(
                        onPressed: () {
                          const snackBar = SnackBar(
                            /// need to set following properties for best effect of awesome_snackbar_content
                            elevation: 0,
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.transparent,
                            content: AwesomeSnackbarContent(
                              title: '700 entreprises trouvées',
                              message: '',
                              contentType: ContentType.success,
                            ),
                          );

                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(snackBar);
                        },
                        child: const Icon(Icons.info_outlined, size: 20)),
                  ),
                ),
              ],
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  Future<void> getLocationUpdates() async {
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;

    _serviceEnabled = await _locationController.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await _locationController.requestService();
    }

    _permissionGranted = await _locationController.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await _locationController.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    LocationData currentLocation = await _locationController.getLocation();
    if (currentLocation.latitude != null && currentLocation.longitude != null) {
      setState(() {
        _currenP =
            LatLng(currentLocation.latitude!, currentLocation.longitude!);
        _setCustomMarker(); // Update markers if location changes
      });

      // Move the camera to the user's current location
      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(_currenP!, 14),
      );
    }
  }
}
*/