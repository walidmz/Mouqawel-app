import 'package:flutter/material.dart';
import 'package:mouqawel_app/appel_offre.dart';
import 'package:mouqawel_app/fluster_screen.dart';
import 'package:mouqawel_app/prix_materiaux.dart';
import 'package:mouqawel_app/provider.dart';
import 'package:mouqawel_app/services_screen.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class MouqawelBottomNavbar extends StatefulWidget {
  const MouqawelBottomNavbar({Key? key}) : super(key: key);

  @override
  _MouqawelBottomNavbarState createState() => _MouqawelBottomNavbarState();
}

class _MouqawelBottomNavbarState extends State<MouqawelBottomNavbar> {
  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    // Determine the selected index based on the current screen
    int currentPageIndex = 0;

    if (navigationProvider.currentScreen is FlusterScreen) {
      currentPageIndex = 0;
    } else if (navigationProvider.currentScreen is AppelOffre) {
      currentPageIndex = 1;
    } else if (navigationProvider.currentScreen is PrixMateriaux) {
      currentPageIndex = 2;
    } else if (navigationProvider.currentScreen is ServicesScreen) {
      currentPageIndex = 4; // Assuming there's a screen for index 3
    } else {
      currentPageIndex = 3;
    }
    return NavigationBar(
      backgroundColor: const Color(0xFFF7F7F7),
      onDestinationSelected: (int index) {
        // Handle screen changes based on the selected index
        switch (index) {
          case 0:
            navigationProvider
                .setScreen(FlusterScreen(key: FlusterScreen.flusterScreenKey));
            break;
          case 1:
            navigationProvider.setScreen(const AppelOffre());
            break;
          case 2:
            navigationProvider.setScreen(const PrixMateriaux());
            break;
          case 3:
            // Handle index 3 if you have a corresponding screen
            break;
          case 4:
            navigationProvider.setScreen(const ServicesScreen());
          // Add more cases as needed for other screens
        }
        // No need to manually update currentPageIndex; it will be re-evaluated in the next build
      },
      selectedIndex: currentPageIndex, // Use the evaluated current page index
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      destinations: <Widget>[
        NavigationDestination(
          selectedIcon: const Icon(
            Icons.home,
          ),
          icon: const Icon(
            Icons.home,
            color: Colors.black,
          ),
          label: tr('Accueil'),
        ),
        NavigationDestination(
          icon: Badge(
            isLabelVisible: false,
            child: Image.asset(
              'assets/images/route.png',
              height: 26,
              width: 26,
            ),
          ),
          label: tr('AO'),
        ),
        NavigationDestination(
          icon: const Badge(
            isLabelVisible: false,
            child: Icon(
              Icons.bar_chart_rounded,
              color: Colors.black,
            ),
          ),
          label: tr('Prix'),
        ),
        NavigationDestination(
          icon: Badge(
            isLabelVisible: false,
            child: Image.asset(
              'assets/images/rainy.png',
              width: 24,
              height: 24,
            ),
          ),
          label: tr('Pluie'),
        ),
        NavigationDestination(
          icon: const Icon(
            Icons.shopping_basket_rounded,
            color: Colors.black,
          ),
          label: tr('Services'),
        ),
      ],
    );
  }
}
