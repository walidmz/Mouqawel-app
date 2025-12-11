import 'package:flutter/material.dart';
import 'package:mouqawel_app/ajouter_panier.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/service_image_container.dart';
import 'package:mouqawel_app/widgets/service_widget.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';
import 'package:provider/provider.dart';

class ServiceDatails extends StatefulWidget {
  const ServiceDatails({super.key});

  @override
  State<ServiceDatails> createState() => _ServiceDatailsState();
}

class _ServiceDatailsState extends State<ServiceDatails> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Services",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: ServiceImageContainer(
                  height: 250,
                ),
              ),
              const Text(
                "Abonnement Entreprise",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text(
                  ("599.00 Tnd"),
                  style: TextStyle(color: Colors.amber),
                ),
              ),
              const Text(
                  "L’Abonnement Entreprise vous permet d’avoir les services suivants :\n – 3 Comptes sur Mouqawel.tn\n – Suivi des appels d’offres BTP (notification sur mobile)\n – Téléchargement des prix des matériaux de construction en PDF\n – Consultation de la documentation BTP\n – Consultation des données pluviométriques\n – Suivi en temps réel des prévisions météo\n – Consultation des événements BTP\n – Inscription de votre entreprise sur la carte interactive des entreprises BTP\n – Création de votre fiche entreprise"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (quantity > 1) quantity--;
                        });
                      },
                      icon: const Icon(
                        Icons.remove,
                        size: 20,
                      ),
                    ),
                    SizedBox(
                      width: 37,
                      height: 45,
                      child: TextField(
                        textAlign: TextAlign.center,
                        readOnly: true,
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 10),
                          hintText: quantity.toString(),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      },
                      icon: const Icon(
                        Icons.add,
                        size: 20,
                      ),
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        navigationProvider.setScreen(const AjouterPanier());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                            side: BorderSide(
                                color: Colors.grey[600]!, width: 0.5)),
                      ),
                      child: const Text(
                        "Ajouter au panier",
                        style: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: Text("Catégorie :  Abonnements ")),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 10.0),
                      child: Text(
                        "Produits Similaires ",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 25),
                      ),
                    ),
                    SizedBox(
                      height: 300,
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.55,
                        children: const <Widget>[
                          ServiceWidget(),
                          ServiceWidget(),
                          ServiceWidget(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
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
