import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mouqawel_app/widgets/blurry_image.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';

class EventDetails extends StatefulWidget {
  final String markerName;
  final LatLng markerPosition;
  final String imagePath;
  final String activity;

  const EventDetails({
    required this.markerName,
    required this.markerPosition,
    required this.imagePath,
    required this.activity,
  });

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  late GoogleMapController _mapController;
  double value = 3.5;

  // Set initial camera position based on marker's position
  CameraPosition _initialCameraPosition() {
    return CameraPosition(
      target: widget.markerPosition, // Set the target to the marker's position
      zoom: 10, // Set the zoom level to 14
    );
  }

  // Method to handle when the map is created
  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5.0),
            child: Text(
              "Détails de l'évènement :",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 5.0),
            child: Text(
              "BATIMAT : Salon international de construction",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          const BlurryImageBorder(
              imagePath: 'assets/images/event1.png', width: 300, height: 300),
          const SizedBox(height: 20),
          const Row(
            children: [
              Icon(Icons.calendar_today),
              Text(
                "  Date/heure",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const Text(
            "Date(s)- 30/09/2024 - 03/10/2024",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
          const Text(
            "Toute la journée",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Icon(Icons.location_on),
              Text(
                "  Emplacement ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const Text(
            "Parc des expositions Paris Nord Villepinte",
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w400, color: Colors.blue),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            decoration: BoxDecoration(border: Border.all(width: 0.5)),
            height: 300,
            child: GoogleMap(
              onMapCreated: _onMapCreated,
              initialCameraPosition: _initialCameraPosition(),
              mapType: MapType.hybrid,
              markers: {
                Marker(
                  markerId: MarkerId(widget.markerName),
                  position: widget.markerPosition,
                  infoWindow: InfoWindow(title: widget.markerName),
                ),
              },
            ),
          ),
          const Text(
            "Partager :",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          Row(children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/facebook.png',
                  width: 40, height: 40),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/twitter.png',
                  width: 40, height: 40),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/linkedin.png',
                  width: 40, height: 40),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/whatsapp.png',
                  width: 40, height: 40),
            ),
          ]),
          const Padding(
            padding: EdgeInsets.only(top: 20),
            child: Customgreyline(),
          ),
          const Padding(
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.calendar_month),
                  Text(" aout 29, 2024 / by Mouqawel / in Génie Civil"),
                ],
              )),
              const OurSponsors(),
        ]),
      ),
    );
  }
}
