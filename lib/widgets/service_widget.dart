import 'package:flutter/material.dart';
import 'package:mouqawel_app/ajouter_panier.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/service_datails.dart';
import 'package:mouqawel_app/widgets/service_image_container.dart';
import 'package:provider/provider.dart';

class ServiceWidget extends StatelessWidget {
  const ServiceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Here, you can use constraints.maxWidth to calculate the height based on width
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 0.3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  navigationProvider.setScreen(ServiceDatails());
                },
                child: const ServiceImageContainer(
                  height: 165,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 3.0),
                child: GestureDetector(
                  onTap: () {
                    navigationProvider.setScreen(ServiceDatails());
                  },
                  child: const Text(
                    "Abonnement Entreprise ",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
                  ),
                ),
              ),
              const Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: const Text("199 Tnd",
                      style: TextStyle(color: Colors.amber, fontSize: 18)),
                ),
              ),
              const SizedBox(height: 3),
              ElevatedButton(
                onPressed: () {
                  navigationProvider.setScreen(const AjouterPanier());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  elevation: 0,
                  minimumSize: const Size.fromHeight(40),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                      side: BorderSide(color: Colors.grey[300]!, width: 0.5)),
                ),
                child: const Text(
                  "Ajouter au panier",
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
