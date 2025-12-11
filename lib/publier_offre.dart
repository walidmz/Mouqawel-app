import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/custom_line.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';
import 'package:searchfield/searchfield.dart';

class PublierOffre extends StatefulWidget {
  const PublierOffre({super.key});

  @override
  State<PublierOffre> createState() => _PublierOffreState();
}

class _PublierOffreState extends State<PublierOffre> {
  final List<DropdownMenuItem<String>> items = [
    const DropdownMenuItem(child: Text("Stage"), value: "Stage"),
    const DropdownMenuItem(child: Text("Permanent"), value: "Permanent"),
    const DropdownMenuItem(
        child: Text("Temps partiel"), value: "Temps partiel"),
    const DropdownMenuItem(child: Text("Temporaire"), value: "Temporaire"),
    const DropdownMenuItem(child: Text("Par jour"), value: "Par jour"),
  ];
  String? fileName;

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        fileName = result.files.single.name; // Get file name
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5.0),
            child: Text(
              "Publier une offre",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const Text(
            "Votre compte",
            style: TextStyle(fontSize: 16),
          ),
          const Text(
            "Vous etes actuellement connecté comme étant",
            style: TextStyle(fontSize: 16),
          ),
          const Row(
            children: [
              Text(
                "Nom d'utilisateur",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                width: 15,
              ),
              Icon(Icons.key),
              Text(
                "Quitter",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: CustomLine2(),
          ),
          const Text(
            "Nom de l'offre d'emploi",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "Nom de l'offre",
                labelStyle: TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Localisation(optionnel)",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "Par exemple: Ariana, Tunis, Sousse...",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
                "Laissez vide si l'offre peut etre pourvue depuis n'importe ou (ex : télétravail)"),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          Row(
            children: [
              Checkbox.adaptive(
                  value: false,
                  onChanged: (bool? value) {
                    setState(() {
                      value = true;
                    });
                  }),
              const Text(
                "Emploi en distanciel(optionnel)",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text("Sélectionnez ceci si le poste est en ditanciel ")),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Type d'offre d'emploi",
            style: TextStyle(fontSize: 16),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SizedBox(
              height: 35,
              child: SearchField<String>(
                searchInputDecoration: SearchInputDecoration(
                  hintText: "choisir le type d'offre d'emploi",
                  hintStyle: const TextStyle(
                    color: Color.fromRGBO(193, 189, 189, 0.9),
                  ),
                  contentPadding: const EdgeInsets.only(top: 8, left: 10),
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
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Description",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: SizedBox(
              height: 150,
              child: TextFormField(
                expands: true,
                minLines: null,
                maxLines: null,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12))),
                  labelText: "Description",
                  labelStyle: const TextStyle(
                    color: Color.fromARGB(255, 148, 148, 148),
                  ),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Courriel de candidature",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "   @  Email",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: CustomLine2(),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Text(
              "Détails de l'entreprise/organisation",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
          ),
          const Text("Nom de l'entreprise", style: TextStyle(fontSize: 16)),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "Saisir le nom de l'entreprise",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text("Site (optionnel)", style: TextStyle(fontSize: 16)),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              initialValue: "http://",
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text("Slogan (optionnel)", style: TextStyle(fontSize: 16)),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "Décrire rapidement l'entreprise",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Vidéo (optionnel)",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "Lien vers une vidéo présentant votre societé ",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Compte Twittter (optionnel)",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12))),
                labelText: "@votreEntreprise",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                ),
              ),
            ),
          ),
          const Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Customgreyline(),
          ),
          const Text(
            "Logo (optionnel)",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(
            height: 8,
          ),
          Row(children: [
            TextButton.icon(
              style: TextButton.styleFrom(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  side: BorderSide(color: Colors.black, width: 1),
                ),
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
              ),
              onPressed: pickFile,
              icon: const Icon(Icons.attach_file),
              label: const Text("Choisir un fichier"),
            ),
            SizedBox(
              width: 10,
            ),
            if (fileName != null)
              SizedBox(width: 150, child: Text('Selected file: $fileName')),
          ]),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: Customgreyline(),
          ),
          Row(
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    side: BorderSide(color: Colors.black, width: 0.3),
                  ),
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.black,
                ),
                onPressed: pickFile,
                icon: const Icon(Icons.remove_red_eye),
                label: const Text("Prévisualiser"),
              ),
              const SizedBox(width: 20),
              TextButton.icon(
                style: TextButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    side: BorderSide(color: Colors.black, width: 0.3),
                  ),
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.black,
                ),
                onPressed: pickFile,
                icon: const Icon(Icons.save_alt),
                label: const Text("Enregistrer brouillon"),
              ),
            ],
          ),
          const OurSponsors(),
        ]),
      ),
    );
  }
}
