import 'package:flutter/material.dart';

class ServiceImageContainer extends StatefulWidget {
  final double height;
  const ServiceImageContainer({
    super.key,
    required this.height,
  });

  @override
  State<ServiceImageContainer> createState() => _ServiceImageContainerState();
}

class _ServiceImageContainerState extends State<ServiceImageContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height, // Fixed height for the image
      child: Stack(
        children: [
          Image.asset(
            "assets/images/service.jpeg",
            fit: BoxFit.cover,
            width: double.infinity,
            height: widget.height,
          ),
          Align(
            alignment: Alignment.center, // Center the text in the Stack
            child: Container(
              padding: const EdgeInsets.all(8.0),
              width: widget.height / 2 +
                  20, // Set the width to make the container a circle
              height:
                  widget.height / 2 + 20, // Height equal to width for a circle
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                shape: BoxShape.circle, // Make the container circular
              ),
              child: Center(
                child: Text(
                  "Entreprise",
                  style: TextStyle(
                      color: Colors.amber,
                      fontSize: widget.height / 10,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
