import 'dart:async';
import 'package:flutter/material.dart';

class SponsorsCarousel extends StatefulWidget {
  const SponsorsCarousel({Key? key}) : super(key: key);

  @override
  _SponsorsCarouselState createState() => _SponsorsCarouselState();
}

class _SponsorsCarouselState extends State<SponsorsCarousel> {
  int _currentSponsorIndex = 0;
  late Timer _timer;

  final List<String> _sponsorImages = [
    'assets/images/logo-comaf.png',
    'assets/images/logo-sopal.png',
    'assets/images/derbigum-logo.png',
    'assets/images/fnebtp2.png',
    'assets/images/startup-act.png',
    'assets/images/widu.png',
    // Add more sponsor image paths as needed
  ];

  @override
  void initState() {
    super.initState();
    // Start the timer to change the sponsor every 3 seconds
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      setState(() {
        _currentSponsorIndex =
            (_currentSponsorIndex + 1) % _sponsorImages.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Stop the timer when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230, // Adjust the height for the sponsor image
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 800), // Fade transition duration
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: Image.asset(
          _sponsorImages[_currentSponsorIndex],
          key: ValueKey<int>(
              _currentSponsorIndex), // Assign a unique key for each image
          fit: BoxFit.contain, // Adjust the fit based on your needs
        ),
      ),
    );
  }
}
