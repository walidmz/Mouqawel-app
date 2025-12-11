import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/offre.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';

class AppelOffre extends StatefulWidget {
  const AppelOffre({super.key});

  @override
  _AppelOffreState createState() => _AppelOffreState();
}

class _AppelOffreState extends State<AppelOffre> {
  final List<Offer> entries = <Offer>[
    Offer(),
    Offer(),
    Offer(),
    Offer(),
    Offer(),
    Offer(),
    Offer(),
    Offer(),
    Offer(),
  ];
  int currentPage = 1;
  final int itemsPerPage = 4;

// Calculate total pages
  int get totalPages => (entries.length / itemsPerPage).ceil();

// Get the current page items
  List<Offer> get currentItems {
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

  DateTime _selectedDay = DateTime.now(); // Set today's date as default
  DateTime _focusedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Offer(),
            const SizedBox(
              height: 40,
            ),
            const Offer(),
            const SizedBox(
              height: 40,
            ),
            const Offer(),
            const SizedBox(
              height: 40,
            ),
            const Offer(),
            const SizedBox(
              height: 40,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Stack(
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
            ),
            SizedBox(height: 40,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(width: 0.3, color: Colors.grey),
                    borderRadius: BorderRadius.circular(15)),
                child: const Center(
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Tous les Appels d'offre",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w400),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: CustomLine2(),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 15),
                            child: Row(
                              children: [
                                Icon(Icons.clear_all_sharp),
                                Text("Appels d'offre BTP (19)"),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 40),
                            child: Row(
                              children: [
                                Icon(Icons.add),
                                Text("VRD (2)"),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 40),
                            child: Row(
                              children: [
                                Icon(Icons.add),
                                Text("Autres travaux (5)"),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 40),
                            child: Row(
                              children: [
                                Icon(Icons.add),
                                Text("Génie civil (11)"),
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
              ),
            ),

            // Calendar at the bottom
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(width: 0.3, color: Colors.grey),
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TableCalendar(
                    focusedDay: _focusedDay,
                    firstDay: DateTime.utc(2000, 1, 1),
                    lastDay: DateTime.utc(2100, 12, 31),
                    selectedDayPredicate: (day) {
                      return isSameDay(
                          _selectedDay, day); // Highlight selected day
                    },
                    calendarFormat: _calendarFormat,
                    onFormatChanged: (format) {
                      setState(() {
                        _calendarFormat = format;
                      });
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay; // Update selected day
                        _focusedDay = focusedDay; // Update focused day
                      });
                    },
                    calendarStyle: const CalendarStyle(
                      todayDecoration: BoxDecoration(
                        color: Colors.amber, // Highlight today's date
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: Colors.blue, // Highlight selected date
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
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
                            child: SponsorsCarousel()),
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
