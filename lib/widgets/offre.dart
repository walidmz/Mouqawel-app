import 'package:flutter/material.dart';
import 'package:mouqawel_app/appel_doffre_details.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/custom_line.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:provider/provider.dart';

class Offer extends StatelessWidget {
  const Offer({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Text(
            "Construction du poste GIS 400/225 KV de Grombalia 2 ",
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 19),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: CustomLine2(),
        ),
        const Padding(
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: Text("© Mouqawel.tn - Source : TUNEPS")),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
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
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextButton(
                onPressed: () {
                  navigationProvider.setScreen(const AppelDoffreDetails());
                },
                child: Text("Lire la suite > "))),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Customgreyline(),
        ),
      ],
    );
  }
}
