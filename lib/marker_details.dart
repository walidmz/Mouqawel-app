import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';

class MarkerDetails extends StatefulWidget {
  final String markerName;
  final LatLng markerPosition;
  final String imagePath;
  final String activity;

  const MarkerDetails({
    required this.markerName,
    required this.markerPosition,
    required this.imagePath,
    required this.activity,
  });

  @override
  _MarkerDetailsState createState() => _MarkerDetailsState();
}

class _MarkerDetailsState extends State<MarkerDetails> {
  late GoogleMapController _mapController;
  double value = 3.5;

  // Set initial camera position based on marker's position
  CameraPosition _initialCameraPosition() {
    return CameraPosition(
      target: widget.markerPosition,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 400,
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
            Padding(
              padding: const EdgeInsets.only(left: 15, top: 25),
              child: Text(
                widget.markerName,
                style:
                    const TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.place,
                    color: Colors.amber,
                  ),
                  Text(
                    "organization address",
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 20),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: CustomLine2(),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 15, top: 15),
              child: Row(
                children: [
                  Icon(Icons.remove_red_eye),
                  Text(
                    "164",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 15, top: 8, bottom: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.verified_user_sharp,
                    color: Colors.lightGreen,
                  ),
                  Text(
                    " Entreprise Agréée par l'Etat",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 0.3, color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      Container(
                        width: 300,
                        height: 300,
                        decoration: BoxDecoration(
                          border: Border.all(width: 0.3, color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            widget.imagePath,
                            width: 150,
                            height: 150,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Activité :",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 18),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                widget.activity,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w300, fontSize: 17),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: DottedLine(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          lineLength: double.infinity,
                          lineThickness: 1.0,
                          dashLength: 2,
                          dashColor: Colors.blueGrey[300]!,
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapColor: Colors.transparent,
                          dashGapRadius: 0.0,
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Catégorie :",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 18),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "Unique",
                                style: TextStyle(
                                    fontWeight: FontWeight.w300, fontSize: 17),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: DottedLine(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          lineLength: double.infinity,
                          lineThickness: 1.0,
                          dashLength: 2,
                          dashColor: Colors.blueGrey[300]!,
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapColor: Colors.transparent,
                          dashGapRadius: 0.0,
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Gouvernorat :",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 18),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "static",
                                style: TextStyle(
                                    fontWeight: FontWeight.w300, fontSize: 17),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: DottedLine(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          lineLength: double.infinity,
                          lineThickness: 1.0,
                          dashLength: 2,
                          dashColor: Colors.blueGrey[300]!,
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapColor: Colors.transparent,
                          dashGapRadius: 0.0,
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Plafond :",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 18),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "illimité",
                                style: TextStyle(
                                    fontWeight: FontWeight.w300, fontSize: 17),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 35,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(width: 0.3, color: Colors.grey),
                ),
                child: const Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text("Spécialtés",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w500)),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                      child: CustomLine2(),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Icon(
                            Icons.verified,
                            color: Colors.green,
                          ),
                          SizedBox(width: 20),
                          Flexible(
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 15),
                              child: Text(
                                "Laboratoire d'essais et analyse des sols et matériaux ",
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    border: Border.all(width: 0.3, color: Colors.grey),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.transparent,
                                  width: 0.5), // Border around image
                              borderRadius:
                                  BorderRadius.circular(15), // Circular shape
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                  15), // Clip image to circular shape
                              child: Image.asset(
                                'assets/images/noperson.jpeg',
                                width: 100,
                                height: 100,
                                fit: BoxFit
                                    .cover, // Ensures the image covers the circular shape
                              ),
                            ),
                          ),
                        ),
                        DottedLine(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          lineLength: double.infinity,
                          lineThickness: 1.0,
                          dashLength: 2,
                          dashColor: Colors.blueGrey[300]!,
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapColor: Colors.transparent,
                          dashGapRadius: 0.0,
                        ),
                        const Row(
                          children: [
                            Icon(Icons.person),
                            Padding(
                              padding: EdgeInsets.all(15),
                              child: Text("nom et prénom"),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.phone),
                            const Padding(
                              padding: EdgeInsets.only(left: 15, right: 15),
                              child: Text("73441789"),
                            ),
                            SizedBox(
                              height: 22,
                              child: TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors
                                      .grey[300], // Button background color
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        10), // Circular shape
                                    side: BorderSide(
                                        color:
                                            Colors.grey[300]!), // Border color
                                  ),
                                ),
                                child: const Text(
                                  "Click to see",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15, top: 15),
                          child: TextFormField(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12))),
                              labelText: "Nom & Prénom",
                              labelStyle: const TextStyle(
                                color: Color.fromARGB(255, 148, 148, 148),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: TextFormField(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12))),
                              labelText: "Num Téléphone",
                              labelStyle: const TextStyle(
                                color: Color.fromARGB(255, 148, 148, 148),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: TextFormField(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12))),
                              labelText: "Adresse Email",
                              labelStyle: const TextStyle(
                                color: Color.fromARGB(255, 148, 148, 148),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: TextFormField(
                            minLines: 3,
                            maxLines: 6,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12))),
                              labelText: "Message",
                              labelStyle: const TextStyle(
                                color: Color.fromARGB(255, 148, 148, 148),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Checkbox.adaptive(
                                value: false,
                                onChanged: (bool? value) {
                                  setState(() {});
                                }),
                            Text("J'accepte"),
                            TextButton(
                              child: const Text(
                                "les conditions d'utilisation",
                                style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    fontSize: 15),
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border:
                                  Border.all(width: 0.3, color: Colors.grey),
                            ),
                            child: Center(
                              child: TextButton(
                                  onPressed: () {},
                                  child: const Text("Envoyer Message")),
                            ),
                          ),
                        )
                      ],
                    ),
                  )),
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(width: 0.3, color: Colors.grey),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text(
                            "Avis",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w400),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: CustomLine2(),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text("Il n'y a pas d'avis pour le moment"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Notez cette entreprise :",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: RatingStars(
                                    value: value,
                                    onValueChanged: (v) {
                                      //
                                      setState(() {
                                        value = v;
                                      });
                                    },
                                    starBuilder: (index, color) => Icon(
                                      Icons.star_purple500_outlined,
                                      color: color,
                                    ),
                                    starCount: 5,
                                    starSize: 20,
                                    valueLabelColor: const Color(0xff9b9b9b),
                                    valueLabelTextStyle: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w400,
                                        fontStyle: FontStyle.normal,
                                        fontSize: 12.0),
                                    valueLabelRadius: 10,
                                    maxValue: 5,
                                    starSpacing: 2,
                                    maxValueVisibility: true,
                                    valueLabelVisibility: false,
                                    animationDuration:
                                        Duration(milliseconds: 1000),
                                    valueLabelPadding:
                                        const EdgeInsets.symmetric(
                                            vertical: 1, horizontal: 8),
                                    valueLabelMargin:
                                        const EdgeInsets.only(right: 8),
                                    starOffColor: const Color(0xffe7e8ea),
                                    starColor: Colors.yellow,
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ]),
                ),
              ),
            ),
            Center(
              child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Nos sponsors",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                      const CustomLine2(),
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(width: 0.3, color: Colors.grey),
                        ),
                        child: const Padding(
                            padding: EdgeInsets.all(20),
                            child: SponsorsCarousel()),
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
