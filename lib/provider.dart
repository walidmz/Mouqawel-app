import 'package:flutter/material.dart';
import 'package:mouqawel_app/appel_offre.dart';
import 'package:mouqawel_app/first_splash_screen.dart';
import 'package:mouqawel_app/fluster_screen.dart';

class NavigationProvider with ChangeNotifier {
  Widget _currentScreen = FlusterScreen(
      key: FlusterScreen.flusterScreenKey); // Default to FlusterScreen

  //Widget _currentScreen = FirstSplashScreen();

  Widget get currentScreen => _currentScreen;

  void setScreen(Widget screen) {
    _currentScreen = screen;
    notifyListeners(); // Notify the UI to rebuild
  }
}
