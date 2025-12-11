import 'package:flutter/material.dart';
import 'package:searchfield/searchfield.dart';

class SearchDrawer extends StatefulWidget {
  @override
  _SearchDrawerState createState() => _SearchDrawerState();
}

class _SearchDrawerState extends State<SearchDrawer> {
  String? activityValue = "";

  final specialiteEntreprises = [
    "Electricité",
    "Ouvrages d'art",
    "Equipement sanitaires et climatisation",
    "Revêtements routiers",
    "Etanchéité",
    "Signalisation",
    "Fondation spéciale",
    "Terrassements",
    "Isolation frigorifique et thermique",
    "Sondages géotechnique",
    "Menuiserie en aluminium",
    "Entreprise générale Routes",
    "Travaux maritimes",
    "Entreprise générale VRD",
    "Menuiserie en bois",
    "Ouvrages hydrauliques",
    "Menuiserie en pvc",
    "Pose de canalisation gaz",
    "Menuiserie métallique et ferronnerie",
    "Pose de canalisations de télécommunications",
    "Peinture et vitrerie",
    "Pose de canalisations hydrauliques",
    "Sécurité incendie",
    "Eclairage public",
    "Entreprise générale Bâtiment",
    "Acoustique et sonorisation",
    "Ascenseurs",
    "Entretient et réparation des ouvrages d'arts",
    "Charpente métallique",
    "Entretient et réparation des routes",
    "Cuisines et buanderies",
    "Laboratoire d'essais et analyse des sols et matériaux",
  ];
  // List for Bâtiments
  final batimentsList = [
    "Ascenseurs",
    "Charpente métallique",
    "Cuisines et buanderies",
    "Electricité",
    "Equipement sanitaires et climatisation",
    "Etanchéité",
    "Fondation spéciale",
    "Isolation frigorifique et thermique",
    "Menuiserie en aluminium",
    "Menuiserie en bois",
    "Menuiserie en pvc",
    "Menuiserie métallique et ferronnerie",
    "Peinture et vitrerie",
    "Sécurité incendie",
    "Entreprise générale Bâtiment",
    "Acoustique et sonorisation"
  ];

// List for Routes
  final routesList = [
    "Entreprise générale Routes",
    "Eclairage public",
    "Entretient et réparation des ouvrages d'arts",
    "Entretient et réparation des routes",
    "Laboratoire d'essais et analyse des sols et matériaux",
    "Ouvrages d'art",
    "Revêtements routiers",
    "Signalisation",
    "Terrassements"
  ];

// List for Voiries et Réseaux Divers
  final vrdList = [
    "Entreprise générale VRD",
    "Ouvrages hydrauliques",
    "Pose de canalisation gaz",
    "Pose de canalisations de télécommunications",
    "Pose de canalisations hydrauliques"
  ];
  final ISOlist = ["ISO 9000", "ISO 9001", "ISO 9004"];
  final governorates = [
    "Ariana",
    "Béja",
    "Ben Arous",
    "Bizerte",
    "Gabès",
    "Gafsa",
    "Jendouba",
    "Kairouan",
    "Kasserine",
    "Kébili",
    "Kef",
    "Mahdia",
    "Manouba",
    "Médenine",
    "Monastir",
    "Nabeul",
    "Sfax",
    "Sidi Bouzid",
    "Siliana",
    "Sousse",
    "Tataouine",
    "Tozeur",
    "Tunis",
    "Zaghouan",
  ];

  final dropdownList = [
    "Entreprise",
    "    Batiment",
    "    Routes",
    "    Voiries et Réseaux Divers",
    "    Sondage Géothechnique",
    "    Travaux Maritimes",
    "Bureaux d'études",
    "Ingénieurs Conseils",
    "Experts géomètres",
    "Controleurs techniques",
  ];
  final WidgetStateProperty<TextStyle> regularStyle = WidgetStateProperty.all(
      const TextStyle(fontSize: 16, fontWeight: FontWeight.normal));

  final WidgetStateProperty<TextStyle> boldStyle = WidgetStateProperty.all(
      const TextStyle(fontSize: 16, fontWeight: FontWeight.bold));

  final List<String> regularItems = [
    "    Batiment",
    "    Routes",
    "    Voiries et Réseaux Divers",
    "    Sondage Géothechnique",
    "    Travaux Maritimes",
  ];
  final List<DropdownMenuItem<String>> items = [
    const DropdownMenuItem(child: Text("one"), value: "one"),
    const DropdownMenuItem(child: Text("two"), value: "two"),
    const DropdownMenuItem(child: Text("three"), value: "three"),
    const DropdownMenuItem(child: Text("four"), value: "four"),
    const DropdownMenuItem(child: Text("five"), value: "five"),
    const DropdownMenuItem(child: Text("six"), value: "six"),
    const DropdownMenuItem(child: Text("seven"), value: "seven"),
    const DropdownMenuItem(child: Text("eight"), value: "eight"),
    const DropdownMenuItem(child: Text("nine"), value: "nine"),
    const DropdownMenuItem(child: Text("ten"), value: "ten"),
    const DropdownMenuItem(child: Text("eleven"), value: "eleven"),
    const DropdownMenuItem(child: Text("twelve"), value: "twelve"),
    const DropdownMenuItem(child: Text("thirteen"), value: "thirteen"),
  ];
  String? governanteValue = "";
  String? ISOvalue = "";
  String? specialiteValue;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 80, 20, 10),
              child: SearchField<String>(
                searchInputDecoration: SearchInputDecoration(
                  hintText: "Rechercher par nom",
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
                suggestions: items
                    .map(
                      (e) => SearchFieldListItem<String>(
                        e.value!,
                        item: e.value,
                        // Use child to show Custom Widgets in the suggestions
                        // defaults to Text widget
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 10,
                              ),
                              Text(e.value!),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 50, 20),
              child: DropdownMenu<String>(
                width: 265,
                hintText: "Activité",
                dropdownMenuEntries: dropdownList.map((String value) {
                  return DropdownMenuEntry<String>(
                    value: value,
                    label: value,
                    style: regularItems.contains(value)
                        ? ButtonStyle(textStyle: regularStyle)
                        : ButtonStyle(textStyle: boldStyle),
                  );
                }).toList(),
                onSelected: (String? value) {
                  setState(() {
                    activityValue = value;
                    debugPrint('activityValue = $activityValue');
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: DropdownMenu<String>(
                width: 265,
                hintText: "Spécialité",
                dropdownMenuEntries: getSpecialiteDropdownEntries(
                    activityValue), // Call the method here
                onSelected: (String? value) {
                  setState(() {
                    specialiteValue = value;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: DropdownMenu<String>(
                width: 265,
                hintText: "Governaurats",
                dropdownMenuEntries: governorates.map((String value) {
                  return DropdownMenuEntry<String>(
                    value: value,
                    label: value,
                  );
                }).toList(),
                onSelected: (String? value) {
                  setState(() {
                    governanteValue = value;
                    debugPrint('governanteValue = $governanteValue');
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: DropdownMenu<String>(
                width: 265,
                hintText: "ISO",
                dropdownMenuEntries: ISOlist.map((String value) {
                  return DropdownMenuEntry<String>(
                    value: value,
                    label: value,
                  );
                }).toList(),
                onSelected: (String? value) {
                  setState(() {
                    ISOvalue = value;
                    debugPrint('ISOvalue = $ISOvalue');
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
              child: TextButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.black87),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                  fixedSize: WidgetStateProperty.all(const Size.fromWidth(150)),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
                child: const Text("Rechercher"),
              ),
            ),
          ],
        ),
      ),
    );
  }

// Function to get the correct Spécialité dropdown values based on activityValue
  List<DropdownMenuEntry<String>> getSpecialiteDropdownEntries(
      String? activityValue) {
    List<String> specialiteList = [];

    // Populate the list based on activityValue
    if (activityValue == "Entreprise") {
      specialiteList = specialiteEntreprises;
    } else if (activityValue == "    Batiment") {
      specialiteList = batimentsList;
    } else if (activityValue == "    Routes") {
      specialiteList = routesList;
    } else if (activityValue == "    Voiries et Réseaux Divers") {
      specialiteList = vrdList;
    } else if (activityValue == "    Sondage Géothechnique") {
      specialiteList = ["Sondages géotechnique"];
    } else if (activityValue == "    Travaux Maritimes") {
      specialiteList = ["Travaux maritimes"];
    } else if (activityValue == "Bureaux d'études") {
      specialiteList = ["Bureaux d'études"];
    } else if (activityValue == "Ingénieurs Conseils") {
      specialiteList = ["Ingénieurs Conseils"];
    } else if (activityValue == "Controleurs techniques") {
      specialiteList = ["Controleurs techniques"];
    } else if (activityValue == "Experts géomètres") {
      specialiteList = ["Experts géomètres"];
    }

    // Return the list of DropdownMenuEntry for Spécialité or an empty list if no match
    return specialiteList.map((String value) {
      return DropdownMenuEntry<String>(
        value: value,
        label: value,
      );
    }).toList();
  }
}
