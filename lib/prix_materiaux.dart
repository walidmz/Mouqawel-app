import 'package:flutter/material.dart';
import 'package:mouqawel_app/prix_details.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';
import 'package:provider/provider.dart';

class PrixMateriaux extends StatefulWidget {
  const PrixMateriaux({super.key});

  @override
  State<PrixMateriaux> createState() => _PrixMateriauxState();
}

class _PrixMateriauxState extends State<PrixMateriaux> {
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

  // Get the current page items
  List<String> get currentItems {
    int startIndex = (currentPage - 1) * itemsPerPage;
    int endIndex = startIndex + itemsPerPage;
    return entries.sublist(
        startIndex, endIndex > entries.length ? entries.length : endIndex);
  }

  // Handle the "Suivant" button
  void nextPage() {
    if (currentPage < totalPages) {
      setState(() {
        currentPage++;
      });
    }
  }

  // Handle the "Précédent" button
  void previousPage() {
    if (currentPage > 1) {
      setState(() {
        currentPage--;
      });
    }
  }

  // Build page index buttons
  List<Widget> buildPageButtons() {
    List<Widget> pageButtons = [];
    for (int i = 1; i <= totalPages; i++) {
      pageButtons.add(
        SizedBox(
          width: 30, // Make the page index buttons smaller
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                currentPage = i;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  currentPage == i ? Colors.amber : Colors.grey[200],
              padding: const EdgeInsets.all(8), // Smaller padding
              minimumSize: Size.zero, // Ensure the button size is small
            ),
            child: Text(
              '$i',
              style: const TextStyle(
                  fontSize: 12, color: Colors.black), // Smaller font size
            ),
          ),
        ),
      );
    }
    return pageButtons;
  }

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Prix des matériaux de construction :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CustomLine2(),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 270,
                child: ListView.builder(
                  itemCount: currentItems.length,
                  itemBuilder: (BuildContext context, int index) {
                    final int colorCode = (index % 2 == 0) ? 350 : 300;
                    return InkWell(
                      onTap: () {
                        navigationProvider.setScreen(const PrixDetails());
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        height: 50,
                        color: Colors.grey[colorCode],
                        child: Center(
                          child: Text(currentItems[index]),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Stack(
                children: [
                  // "Précédent" button aligned to the left
                  if (currentPage > 1)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.arrow_back), // Backward icon
                        label: const Text("Précédent",
                            style: TextStyle(color: Colors.black)),
                        onPressed: previousPage,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8), // Smaller button size
                          textStyle: const TextStyle(
                              fontSize: 12,
                              color: Colors.black), // Smaller font size
                        ),
                      ),
                    ),

                  // Page buttons aligned at the center
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: buildPageButtons(),
                    ),
                  ),

                  // "Suivant" button aligned to the right
                  if (currentPage < totalPages)
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        onPressed: nextPage,
                        icon: const Icon(Icons.arrow_forward), // Forward icon
                        label: const Text("Suivant",
                            style: TextStyle(color: Colors.black)),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8), // Smaller button size
                          textStyle: const TextStyle(
                              fontSize: 12,
                              color: Colors.black), // Smaller font size
                        ),
                      ),
                    ),
                ],
              ),
              Center(
                child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Nos sponsors",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        ),
                        const Padding(
                          padding:
                              EdgeInsets.only(top: 8.0, right: 15, left: 15),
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
                              child: SponsorsCarousel()),
                        ),
                      ],
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
