import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mouqawel_app/event_details.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/widgets/blurry_image.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';
import 'package:provider/provider.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        child: Table(
                          border: const TableBorder.symmetric(
                            inside:
                                BorderSide(width: 0, color: Color(0xFFF7F7F7)),
                            outside: BorderSide(width: 0.1),
                          ),
                          children: [
                            const TableRow(
                              children: [
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(
                                        8), // Set padding for cell content
                                    child: Center(
                                      child: Text(
                                        'Evènements',
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ),
                                ),
                                TableCell(
                                  verticalAlignment:
                                      TableCellVerticalAlignment.middle,
                                  child: Padding(
                                    padding: EdgeInsets.all(
                                        8), // Set padding for cell content
                                    child: Center(
                                      child: Text(
                                        'Description',
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            TableRow(
                              children: [
                                TableCell(
                                  verticalAlignment:
                                      TableCellVerticalAlignment.fill,
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                        8), // Set padding for cell content
                                    child: Center(
                                      child: GestureDetector(
                                        onTap: () {
                                          navigationProvider.setScreen(
                                            const EventDetails(
                                              markerName:
                                                  "Societe general engineering",
                                              markerPosition: LatLng(
                                                  34.87472553512201,
                                                  9.649639812907381),
                                              imagePath:
                                                  'assets/images/event1.png',
                                              activity: "activity",
                                            ),
                                          );
                                        },
                                        child: const BlurryImageBorder(
                                          imagePath:
                                              'assets/images/event1.png', // Image path
                                          width: 150, // Desired width
                                          height: 150, // Desired height
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                TableCell(
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                        8), // Set padding for cell content
                                    child: Center(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              navigationProvider.setScreen(
                                                const EventDetails(
                                                  markerName:
                                                      "Societe general engineering",
                                                  markerPosition: LatLng(
                                                      34.87472553512201,
                                                      9.649639812907381),
                                                  imagePath:
                                                      'assets/images/event1.png',
                                                  activity: "activity",
                                                ),
                                              );
                                            },
                                            child: const Text(
                                              'BATIMAT : Salon international de construction',
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 16),
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          const Text(
                                            "30/09/2024 - 03/10/2024",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w600),
                                          ),
                                          const Text("Toute la journée ",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400)),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          const Text(
                                              "Parc des expostions - Paris Nord Villepinte paris",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            TableRow(
                              children: [
                                const TableCell(
                                  verticalAlignment:
                                      TableCellVerticalAlignment.fill,
                                  child: Padding(
                                    padding: EdgeInsets.all(
                                        8), // Set padding for cell content
                                    child: Center(
                                      child: BlurryImageBorder(
                                        imagePath:
                                            'assets/images/event2.jpg', // Image path
                                        width: 150, // Desired width
                                        height: 150, // Desired height
                                      ),
                                    ),
                                  ),
                                ),
                                TableCell(
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                        8), // Set padding for cell content
                                    child: Center(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              print('clicked');
                                            },
                                            child: const Text(
                                              'BATIMAT : Salon international de construction',
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 16),
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          const Text(
                                            "30/09/2024 - 03/10/2024",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w600),
                                          ),
                                          const Text("Toute la journée ",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400)),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          const Text(
                                              "Parc des expostions - Paris Nord Villepinte paris",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const OurSponsors(),
                    ]))));
  }
}
