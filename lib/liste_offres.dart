import 'package:flutter/material.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/publier_offre.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:mouqawel_app/widgets/offre_emploi.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';
import 'package:provider/provider.dart';

class ListeOffres extends StatefulWidget {
  const ListeOffres({super.key});

  @override
  State<ListeOffres> createState() => _ListeOffresState();
}

class _ListeOffresState extends State<ListeOffres> {
  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: SizedBox(
                width: 400,
                child: Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                        side: BorderSide(color: Colors.black, width: 0.3),
                      ),
                      backgroundColor: Colors.amber[300]!.withOpacity(0.8),
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      navigationProvider.setScreen(const PublierOffre());
                    },
                    icon: const Icon(Icons.add_box_rounded),
                    label: const Text("Ajouter une offre d'emploi"),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: Text(
                "Liste des offres",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              decoration: BoxDecoration(color: Colors.grey[200]),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 15),
                    child: TextFormField(
                      decoration: InputDecoration(
                        filled: true,
                        prefixIcon: const Icon(Icons.key),
                        prefixIconColor: Colors.grey[400],
                        fillColor: Colors.white,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 8),
                        ),
                        labelText: "Mots-clés",
                        labelStyle: const TextStyle(color: Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal:
                              12.0, // Optional: Adjust horizontal padding
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: TextFormField(
                      decoration: InputDecoration(
                        filled: true,
                        prefixIcon: const Icon(Icons.location_on),
                        prefixIconColor: Colors.grey[400],
                        fillColor: Colors.white,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 8),
                        ),
                        labelText: "Localisation",
                        labelStyle: const TextStyle(color: Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal:
                              12.0, // Optional: Adjust horizontal padding
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 15),
                    child: Row(
                      children: [
                        Checkbox.adaptive(
                            value: false,
                            onChanged: (bool? value) {
                              setState(() {
                                value = true;
                              });
                            }),
                        Text("Postes de télétravail uniquement"),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 15, right: 15, bottom: 20),
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 0.3, color: Colors.black),
                      ),
                      child: Center(
                        child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Rechercher de offres d'emploi",
                              style: TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                            )),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[150],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Row(
                        children: [
                          Checkbox.adaptive(
                              value: false,
                              onChanged: (bool? value) {
                                setState(() {});
                              }),
                          const Text("Stage"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox.adaptive(
                              value: false,
                              onChanged: (bool? value) {
                                setState(() {});
                              }),
                          const Text("Permanent"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox.adaptive(
                              value: false,
                              onChanged: (bool? value) {
                                setState(() {});
                              }),
                          const Text("Temps partiel"),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Row(
                        children: [
                          Checkbox.adaptive(
                              value: false,
                              onChanged: (bool? value) {
                                setState(() {});
                              }),
                          const Text("Par jour"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox.adaptive(
                              value: false,
                              onChanged: (bool? value) {
                                setState(() {});
                              }),
                          const Text("Temporaire"),
                        ],
                      ),
                    ],
                  ),
                  const Customgreyline(),
                ],
              ),
            ),
            const OffreEmploi(),
            const OffreEmploi(),
            const OffreEmploi(),
            const OffreEmploi(),
            const OurSponsors()
          ],
        ),
      ),
    );
  }
}
