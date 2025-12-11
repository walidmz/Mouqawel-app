import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/brouillon_widget.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';
import 'package:searchfield/searchfield.dart';

class Brouillons extends StatefulWidget {
  const Brouillons({super.key});

  @override
  State<Brouillons> createState() => _BrouillonsState();
}

class _BrouillonsState extends State<Brouillons> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Vos Brouillons",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 40,
              ),
              SizedBox(
                width: 250,
                height: 35,
                child: SearchField<String>(
                  suggestions: [],
                  searchInputDecoration: SearchInputDecoration(
                    prefixIcon: Icon(Icons.search),
                    contentPadding: EdgeInsets.only(top: 4),
                    hintText: "Rechercher ",
                    hintStyle: const TextStyle(
                      color: Color.fromRGBO(193, 189, 189, 0.9),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(7),
                      borderSide: const BorderSide(
                          color: Color.fromRGBO(193, 189, 189, 0.8),
                          width: 0.1,
                          style: BorderStyle.solid),
                    ),
                  ),
                  maxSuggestionsInViewPort: 5,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextButton.icon(
                style: TextButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    side: BorderSide(color: Colors.black, width: 0.3),
                  ),
                  backgroundColor: Colors.amber[300]!.withOpacity(0.8),
                  foregroundColor: Colors.black,
                ),
                onPressed: () {},
                icon: const Icon(Icons.add_box_rounded),
                label: const Text("Ajouter une offre d'emploi"),
              ),
              const BrouillonWidget(),
              const BrouillonWidget(),
              const BrouillonWidget(),
              const BrouillonWidget(),
              const OurSponsors(),
            ],
          ),
        ),
      ),
    );
  }
}
