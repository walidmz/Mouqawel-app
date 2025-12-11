import 'dart:async';
import 'dart:math';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:mouqawel_app/place_model.dart';
import 'package:fluster/fluster.dart';

class FlusterScreen extends StatefulWidget {
  static final GlobalKey<_FlusterScreenState> flusterScreenKey =
      GlobalKey<_FlusterScreenState>();

  const FlusterScreen({super.key});

  @override
  State<FlusterScreen> createState() => _FlusterScreenState();
}

class _FlusterScreenState extends State<FlusterScreen> {
  Location _locationController = Location();
  GoogleMapController? _mapController;
  final _custominfowindowController = CustomInfoWindowController();
  double _currentZoom = 7.0;
  BitmapDescriptor? yellowmarker;
  BitmapDescriptor? compassmarker;
  BitmapDescriptor? bluemarker;
  BitmapDescriptor? redmarker;
  BitmapDescriptor? clusterIcon;

  static const LatLng _pYellow = LatLng(34.87472553512201, 9.649639812907381);
  static const LatLng _pCompass = LatLng(33, 10);
  static const LatLng _pBlue = LatLng(34.5, 9.8);
  static const LatLng _pRed = LatLng(34, 9.3);
  LatLng? _currenP;
  Timer? _debounce;

  Set<Marker> _displayedMarkers = {};
  Fluster<MapMarker>? fluster;
  List<MapMarker> allMarkers = [];
  List<Marker> visibleMarkers = [];
  @override
  void initState() {
    super.initState();
    _setCustomMarker();
  }

  @override
  void dispose() {
    _custominfowindowController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  void _setCustomMarker() async {
    yellowmarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/yellowmarker.png',
    );
    compassmarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/compassmarker.png',
    );
    bluemarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/bluemarker.png',
    );
    redmarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/redmarker.png',
    );
    clusterIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(60, 60)),
      'assets/images/greencircle.png',
    );

    _initializeMarkers();
  }

  void _initializeMarkers() {
    final markers = <MapMarker>[
      MapMarker(
          id: 'customMarker',
          position: _pYellow,
          type: 'Entreprise',
          icon: yellowmarker!),
      MapMarker(
          id: 'compassMarker',
          position: _pCompass,
          type: 'Expert Géomètre',
          icon: compassmarker!),
      MapMarker(
          id: 'blueMarker',
          position: _pBlue,
          type: 'Bureau d\'études',
          icon: bluemarker!),
      MapMarker(
          id: 'redMarker',
          position: _pRed,
          type: 'Controleur technique',
          icon: redmarker!),
      MapMarker(
          id: 'marker1',
          position: const LatLng(36.8065, 10.1815),
          type: 'Entreprise',
          icon: BitmapDescriptor.defaultMarker), // Tunis
      MapMarker(
          id: 'marker2',
          position: const LatLng(35.8256, 10.637),
          type: 'Entreprise',
          icon: BitmapDescriptor.defaultMarker), // Sousse
      MapMarker(
          id: 'marker3',
          position: const LatLng(35.6781, 10.0963),
          type: 'Bureau d\'études',
          icon: BitmapDescriptor.defaultMarker), // Monastir
      MapMarker(
          id: 'marker4',
          position: const LatLng(35.1676, 8.8306),
          type: 'Controleur technique',
          icon: BitmapDescriptor.defaultMarker), // Gafsa
      MapMarker(
          id: 'marker5',
          position: const LatLng(33.8869, 10.0982),
          type: 'Expert Géomètre',
          icon: BitmapDescriptor.defaultMarker), // Medenine
      MapMarker(
          id: 'marker6',
          position: const LatLng(33.5034, 11.0732),
          type: 'Bureau d\'études',
          icon: BitmapDescriptor.defaultMarker), // Djerba
      MapMarker(
          id: 'marker7',
          position: const LatLng(34.7359, 10.7563),
          type: 'Controleur technique',
          icon: BitmapDescriptor.defaultMarker), // Sfax
      MapMarker(
          id: 'marker8',
          position: const LatLng(35.6781, 9.3764),
          type: 'Expert Géomètre',
          icon: BitmapDescriptor.defaultMarker), // Kairouan
      MapMarker(
          id: 'marker9',
          position: const LatLng(37.2744, 9.8731),
          type: 'Bureau d\'études',
          icon: BitmapDescriptor.defaultMarker), // Bizerte
      MapMarker(
          id: 'marker10',
          position: const LatLng(36.8665, 11.1037),
          type: 'Entreprise',
          icon: BitmapDescriptor.defaultMarker), // Nabeul
      MapMarker(
          id: 'marker11',
          position: const LatLng(36.7256, 10.4166),
          type: 'Expert Géomètre',
          icon: BitmapDescriptor.defaultMarker), // Ariana
      MapMarker(
          id: 'marker12',
          position: const LatLng(36.4551, 10.7292),
          type: 'Bureau d\'études',
          icon: BitmapDescriptor.defaultMarker), // Hammamet
      MapMarker(
          id: 'marker13',
          position: const LatLng(35.9456, 9.3136),
          type: 'Entreprise',
          icon: BitmapDescriptor.defaultMarker), // El Kef
      MapMarker(
          id: 'marker14',
          position: const LatLng(33.8814, 9.5605),
          type: 'Expert Géomètre',
          icon: BitmapDescriptor.defaultMarker), // Gabes
      MapMarker(
          id: 'marker15',
          position: const LatLng(32.9317, 10.4515),
          type: 'Bureau d\'études',
          icon: BitmapDescriptor.defaultMarker), // Tataouine
      MapMarker(
          id: 'marker16',
          position: const LatLng(34.4216, 8.7841),
          type: 'Controleur technique',
          icon: BitmapDescriptor.defaultMarker), // Tozeur
      MapMarker(
          id: 'marker17',
          position: const LatLng(34.7209, 8.5675),
          type: 'Expert Géomètre',
          icon: BitmapDescriptor.defaultMarker), // Nefta
      MapMarker(
          id: 'marker18',
          position: const LatLng(35.5047, 11.0622),
          type: 'Bureau d\'études',
          icon: BitmapDescriptor.defaultMarker), // Mahdia
      MapMarker(
          id: 'marker19',
          position: const LatLng(36.0863, 8.7158),
          type: 'Expert Géomètre',
          icon: BitmapDescriptor.defaultMarker), // Siliana
      MapMarker(
          id: 'marker20',
          position: const LatLng(36.2079, 8.8269),
          type: 'Controleur technique',
          icon: BitmapDescriptor.defaultMarker), // Béja
    ];

    if (_currenP != null) {
      markers.add(MapMarker(
        id: 'currentLocation',
        position: _currenP!,
        type: "none",
        icon: BitmapDescriptor.defaultMarker,
      ));
    }

    setState(() {
      allMarkers = markers;
      fluster = Fluster<MapMarker>(
        minZoom: 1,
        maxZoom: 17,
        radius: 200,
        extent: 2048,
        nodeSize: 64,
        points: allMarkers,
        createCluster: (BaseCluster? cluster, double? lng, double? lat) =>
            MapMarker(
          id: cluster!.id.toString(),
          position: LatLng(lat!, lng!),
          type: "cluster",
          icon: clusterIcon!,
          isCluster: cluster.isCluster,
          clusterId: cluster.id,
          pointsSize: cluster.pointsSize,
          childMarkerId: cluster.childMarkerId,
        ),
      );

      _updateMarkers();
    });
  }

  void _updateMarkers() async {
    if (fluster == null) {
      print("Fluster is not initialized yet");
      return;
    }

    if (visibleMarkers.isNotEmpty) {
      return;
    }
    final clusters =
        fluster!.clusters([-180, -85, 180, 85], _currentZoom.toInt());

    print("Clusters at zoom $_currentZoom: ${clusters.length}");

    Set<Marker> newMarkers = {};

    for (var cluster in clusters) {
      Marker marker = await cluster.toMarker(
          yellowmarker!,
          compassmarker!,
          redmarker!,
          bluemarker!,
          clusterIcon!,
          _custominfowindowController,
          context,
          _mapController);
      newMarkers.add(marker);
    }

    setState(() {
      _displayedMarkers = newMarkers;
    });
  }

  void filterMarkersByActivity(String activity) async {
    try {
      print("Filtering markers for activity: $activity");
      List<Future<Marker>> markerFutures = allMarkers
          .where((marker) => marker.type == activity)
          .map((marker) => marker.toMarker(
              yellowmarker!,
              compassmarker!,
              redmarker!,
              bluemarker!,
              clusterIcon!,
              _custominfowindowController,
              context,
              _mapController))
          .toList();
      List<Marker> filteredMarkers = await Future.wait(markerFutures);
      _custominfowindowController.hideInfoWindow!();

      setState(() {
        visibleMarkers = filteredMarkers;
        _displayedMarkers = filteredMarkers.toSet();
      });
    } catch (e) {
      print("Error filtering markers: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: _pYellow,
                    zoom: 7,
                  ),
                  markers: _displayedMarkers,
                  myLocationButtonEnabled: false,
                  myLocationEnabled: true,
                  onMapCreated: (controller) {
                    _mapController = controller;
                    _custominfowindowController.googleMapController =
                        controller;
                  },
                  onTap: (LatLng latLng) {
                    if (_custominfowindowController.hideInfoWindow != null) {
                      _custominfowindowController.hideInfoWindow!();
                    }
                  },
                  onCameraMove: (position) {
                    _currentZoom = position.zoom;

                    if (_debounce?.isActive ?? false) _debounce!.cancel();
                    _debounce = Timer(const Duration(milliseconds: 500), () {
                      _updateMarkers();
                    });

                    _custominfowindowController.onCameraMove!();
                  },
                ),
                CustomInfoWindow(
                  controller: _custominfowindowController,
                  height: 220,
                  width: 220,
                  offset: 50,
                ),
              ],
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: SizedBox(
              width: 35,
              height: 35,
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
              width: 35,
              height: 35,
              child: FloatingActionButton(
                onPressed: () {
                  visibleMarkers.clear();
                  _mapController?.animateCamera(
                    CameraUpdate.newLatLngZoom(_pYellow, 7),
                  );
                },
                child: const Icon(Icons.refresh, size: 20),
              ),
            ),
          ),
          Positioned(
            top: 112,
            right: 16,
            child: SizedBox(
              width: 35,
              height: 35,
              child: FloatingActionButton(
                  onPressed: () {
                    const snackBar = SnackBar(
                      elevation: 0,
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.transparent,
                      content: AwesomeSnackbarContent(
                        title: '700 Entreprises trouvées',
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
        _setCustomMarker();
      });

      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(_currenP!, 14),
      );
    }
  }
}
