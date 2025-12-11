import 'package:flutter/material.dart';
import 'package:mouqawel_app/guide_details.dart';
import 'package:mouqawel_app/prix_details.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:mouqawel_app/widgets/our_sponsors.dart';
import 'package:provider/provider.dart';

class ReglementationScreen extends StatefulWidget {
  const ReglementationScreen({super.key});

  @override
  State<ReglementationScreen> createState() => _ReglementationScreenState();
}

final List<String> entries = <String>[
  'Prix des matériaux Janvier 2024 - mars 2024 ',
  'Prix des matériaux Avril 2024 - Juin 2024',
  'Prix des matériaux Juillet 2024 - Aout 2024',
  'Prix des matériaux Septembre 2024 - Novembre 2024',
  'Prix des matériaux Janvier 2023 - mars 2023 ',
  'Prix des matériaux Avril 2023 - Juin 2023',
  'Prix des matériaux Juillet 2023 - Aout 2023',
  'Prix des matériaux Septembre 2023 - Novembre 2023',
  'Prix des matériaux Janvier 2022 - mars 2022 ',
  'Prix des matériaux Avril 2022 - Juin 2022',
  'Prix des matériaux Juillet 2022 - Aout 2022',
  'Prix des matériaux Septembre 2022 - Novembre 2022',
];

// Pagination variables
int currentPage = 1;
final int itemsPerPage = 4;

// Calculate total pages
int get totalPages => (entries.length / itemsPerPage).ceil();

List<String> get currentItems {
  int startIndex = (currentPage - 1) * itemsPerPage;
  int endIndex = startIndex + itemsPerPage;
  return entries.sublist(
      startIndex, endIndex > entries.length ? entries.length : endIndex);
}

class _ReglementationScreenState extends State<ReglementationScreen> {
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
              const Padding(
                padding: EdgeInsets.only(top: 5.0),
                child: Text(
                  "Ressources",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),
              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Customgreyline(),
              ),
              Text("Réglementation BTP : ",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[800])),
              const SizedBox(height: 8),
              SizedBox(
                height: 250,
                child: ListView.builder(
                  itemCount: currentItems.length,
                  itemBuilder: (BuildContext context, int index) {
                    final int colorCode = (index % 2 == 0) ? 300 : 200;
                    return InkWell(
                      onTap: () {
                        navigationProvider.setScreen(const PrixDetails());
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        height: 50,
                        color: Colors.grey[colorCode],
                        child: Center(
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/images/pdf_btp.png",
                                width: 40,
                                height: 40,
                              ),
                              const SizedBox(
                                  width:
                                      10), // Add spacing between image and text
                              Expanded(
                                // Wrap text inside Expanded to allow wrapping
                                child: Text(
                                  currentItems[index],
                                  softWrap: true, // Allows the text to wrap
                                  maxLines: 2, // Optional: Limit to 2 lines
                                  overflow: TextOverflow
                                      .ellipsis, // Add ellipsis if text overflows
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const OurSponsors(),
            ],
          ),
        ),
      ),
    );
  }
}
