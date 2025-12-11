import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/service_widget.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 5),
                child: Text(
                  "Services",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 5, top: 5),
                child: Text(
                  "xx résultats affichés",
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[400]),
                ),
              ),
              // Give GridView a fixed height to avoid infinite expansion
              SizedBox(
                height: 450, // Adjust the height as necessary
                child: GridView.count(
                  crossAxisCount: 2, // Two items per row
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio:
                      0.55, // Adjust the aspect ratio to give more vertical space
                  children: const <Widget>[
                    ServiceWidget(),
                    ServiceWidget(),
                    ServiceWidget(),
                    ServiceWidget(),
                    ServiceWidget(),
                  ],
                ),
              ),

              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Services",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w400),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 8.0),
                        child: CustomLine2(),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: Text("Abonnements"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: Text("Construction"),
                      )
                    ],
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
                      const Padding(
                        padding: EdgeInsets.only(top: 8.0, right: 15, left: 15),
                        child: CustomLine2(),
                      ),
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(width: 0.3, color: Colors.grey),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(20),
                          child: SponsorsCarousel(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
