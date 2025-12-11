import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';

class MentionsLegales extends StatelessWidget {
  const MentionsLegales({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        body: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Mentions légales",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 40,
                ),
                Text("Qui sommes nous ?",
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber)),
                Text(
                  "Mouqawel.tn est une plateforme digitale dédiée aux professionnels du secteur du Bâtiment et des Travaux Publics en Tunisie.",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(
                  height: 20,
                ),
                Text("Proprété intellectuelle :",
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber)),
                Text(
                    "Mouqawel.tn est la propriété de la startup labélisée « Startup Company Mouqawel ». Les autres noms de produits, de services ou d’entreprises mentionnés sur le site mouqawel.tn peuvent être des marques commerciales ou marques déposées appartenant à des tiers et protégées à ce titre par le droit de la Propriété intellectuelle.Tous les textes et œuvres présentés sur ce site sont la propriété de « Startup Company Mouqawel » . Tous droits d’auteur des œuvres réservés. Sauf autorisation formelle écrite et préalable, la reproduction ainsi que toutes utilisations des œuvres autres que la consultation individuelle et privée sont interdites. Toute demande d’autorisation pour quelque utilisation que ce soit doit être adressée au Directeur de la Publication.",
                    style: TextStyle(fontSize: 16)),
                SizedBox(
                  height: 20,
                ),
                Text("Protection des données :",
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber)),
                Text(
                    "Vos données seront enregistrées dans les bases de données de mouqawel.tn et sont destinées à l’usage interne de mouqawel.tn et de ses adhérents seulement. Des informations concernant votre utilisation du site mouqawel.tn peuvent être stockées sur votre ordinateur par le biais de “cookies”. Ces informations permettent d’adapter l’offre de service vous concernant et sont destinées plus généralement à améliorer le contenu et la navigation du site mouqawel.tn .Vous pouvez refuser l’inscription de ces “cookies” sur votre ordinateur en cochant l’option adaptée dans votre navigateur. Vous pouvez également à tout moment effacer les cookies par le biais de votre navigateur. L’adresse de notre site Web est : https://www.mouqawel.tn",
                    style: TextStyle(fontSize: 16)),
                SizedBox(
                  height: 20,
                ),
                Text("Informations de contact :",
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber)),
                Text(
                    "Siège social : Immeuble Tamayouz Centre urbain Nord, 1082 – Tunis – Tunisie \n Siteweb : www.mouqawel.tn\n Email: contact@mouqawel.tn\n Mobile : 92 449 448",
                    style: TextStyle(fontSize: 16)),
                OurSponsors()
              ],
            ))));
  }
}
