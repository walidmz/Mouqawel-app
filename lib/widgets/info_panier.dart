import 'package:flutter/material.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/services_screen.dart';
import 'package:mouqawel_app/widgets/custom_line.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:provider/provider.dart';

class InfoPanier extends StatefulWidget {
  const InfoPanier({super.key});

  @override
  State<InfoPanier> createState() => _InfoPanierState();
}

class _InfoPanierState extends State<InfoPanier> {
  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Container(
      height: 95,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(width: 0.3, color: Colors.grey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomLine(),
          const SizedBox(
            height: 10,
          ),
          const Wrap(
            children: [
              Icon(
                Icons.verified_user,
                color: Colors.amber,
              ),
              Text(
                "Abonnement Entreprise",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              Text(" a été ajouté à votre panier"),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.all<Color>(Colors.grey[200]!),
              ),
              onPressed: () {
                navigationProvider.setScreen(const ServicesScreen());
              },
              child: Text(
                "Poursuivre les achats",
                style: TextStyle(color: Colors.grey[900]!),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
